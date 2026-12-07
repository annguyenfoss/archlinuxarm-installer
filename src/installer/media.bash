# Whole-device selection, partitioning, mounting and cleanup.

validate_disk() {
    local tree type mounts
    tree=$(lsblk -nr -o TYPE,MOUNTPOINTS -- "$disk") || die "Could not inspect $disk."
    while read -r type mounts; do
        if [[ -n $mounts || ! $type =~ ^(disk|loop|part)$ ]]; then
            die "$disk is mounted, busy or has unsupported devices beneath it. Inspect it with lsblk."
        fi
    done <<< "$tree"
}

prepare_destination() {
    local suffix='' commands=(lsblk flock blockdev sfdisk dd mkfs.ext4 mount umount)
    local disk_bytes
    if [[ $layout = directory ]]; then
        [[ -n $root_directory && -z $disk ]] || die 'Generic AArch64 requires --root-directory and a mounted filesystem.'
        require_commands mountpoint flock
        root=$(realpath -e -- "$root_directory") || die "Invalid mountpoint: $root_directory"
        if [[ $root == / ]] || ! mountpoint -q -- "$root"; then
            die 'Specify a mounted target filesystem other than /.'
        fi
        exec {disk_lock}<"$root"
        flock -n "$disk_lock" || die "Another installer holds $root."
        [[ -z $(find "$root" -mindepth 1 -maxdepth 1 ! -name lost+found -print -quit) ]] ||
            die "The target filesystem at $root must be empty."
        return
    fi
    [[ -n $disk && -z $root_directory ]] || die 'Specify a whole block device using -b.'
    disk=$(realpath -e -- "$disk") || die 'Block device path does not exist.'
    [[ -b $disk ]] || die "Not a block device: $disk"
    case "$layout" in
        fat|fat16|esp) commands+=(mkfs.fat) ;;
    esac
    require_commands "${commands[@]}"
    [[ $(lsblk -dnro TYPE -- "$disk") =~ ^(disk|loop)$ ]] || die "Specify a whole disk: $disk"
    [[ $(blockdev --getro "$disk") = 0 ]] || die "$disk is read-only."
    [[ $(blockdev --getss "$disk") = 512 ]] || die 'This layout requires a device with 512-byte logical sectors.'
    disk_bytes=$(blockdev --getsize64 "$disk")
    (( disk_bytes > start * 512 + boot_size * 1048576 + 8 * 1048576 )) || die "$disk is too small for the selected layout."
    exec {disk_lock}<"$disk"
    flock -n "$disk_lock" || die "Another installer holds $disk."
    validate_disk

    if [[ $disk =~ [0-9]$ ]]; then suffix=p; fi
    first_partition=$disk${suffix}1
    root_partition=$first_partition
    case "$layout" in
        fat|fat16|esp|chromeos) root_partition=$disk${suffix}2 ;;
    esac
    root=$workdir/root
    boot=$workdir/boot
    mkdir -- "$root" "$boot"
}

wait_for_partition() {
    local attempt
    for ((attempt=0; attempt<50; attempt++)); do
        [[ -b $1 ]] && return
        sleep 0.1
    done
    die "Partition node did not appear: $1"
}

format_disk() {
    local wipe_mib=8 ext4_options=() fat_options=()
    validate_disk
    log INFO "Preparing $disk for $board ($medium)"
    if [[ $board = rock64 ]]; then wipe_mib=32; fi
    dd if=/dev/zero of="$disk" bs=1M count="$wipe_mib" conv=fsync status=none
    partition_table | sfdisk --lock=no --wipe always --wipe-partitions always "$disk"
    wait_for_partition "$root_partition"
    case "$layout" in
        ext4-legacy) ext4_options=(-O '^metadata_csum,^64bit') ;;
        fat16) fat_options=(-F 16) ;;
        esp) fat_options=(-F 32 -n 'Arch Boot') ;;
    esac
    mkfs.ext4 -F "${ext4_options[@]}" "$root_partition"
    mount -- "$root_partition" "$root"
    root_mounted=1
    case "$layout" in
        fat|fat16|esp)
            wait_for_partition "$first_partition"
            mkfs.fat "${fat_options[@]}" "$first_partition"
            mount -- "$first_partition" "$boot"
            boot_mounted=1
            ;;
    esac
}

cleanup() {
    local status=$?
    trap - EXIT
    if [[ -n $boot_mounted ]]; then umount -- "$boot" || status=1; fi
    if [[ -n $root_mounted ]]; then umount -- "$root" || status=1; fi
    if [[ -n $download_temp ]]; then rm -f -- "$download_temp" || status=1; fi
    if [[ -n $workdir ]]; then
        rm -f -- "$workdir/archive"
        if [[ $layout != directory ]]; then rmdir -- "$boot" "$root" 2>/dev/null || :; fi
        rmdir -- "$workdir" || status=1
    fi
    exit "$status"
}
