# Download and validate files before altering media.

fetch() {
    local file=$1 destination=$cache/$1 base=${2:-$mirror}
    [[ -s $destination ]] && return
    mkdir -p -- "${destination%/*}"
    download_temp=$(mktemp -- "${destination}.part.XXXXXXXX")
    log INFO "Downloading ${base%/}/$file"
    wget --no-verbose --output-document="$download_temp" -- "${base%/}/$file" ||
        die "Could not download $file. Check the mirror or supply it in $cache."
    [[ -s $download_temp ]] || die "Empty download for $file."
    chmod +r -- "$download_temp"
    # Publish one complete download even if another installation fetched it first.
    if ! ln -T -- "$download_temp" "$destination" 2>/dev/null; then
        [[ -s $destination ]] || mv -T -- "$download_temp" "$destination"
    fi
    rm -- "$download_temp"
    download_temp=
}

archive_contains() {
    awk -v file="$1" '$0 == file || $0 == "./" file { found=1 } END { exit !found }' "$workdir/archive"
}

inventory_archive() {
    log INFO "Checking $1"
    bsdtar -tf "$cache/$1" > "$workdir/archive" ||
        die "Could not read $cache/$1. Replace the invalid archive and retry."
}

prepare_assets() {
    local item base=${mirror%/}
    if [[ $board = raspberry-pi ]]; then
        [[ -s $cache/$archive ]] || die "The legacy Pi requires a local $archive in $cache."
    else
        # The older name still works for Pi 2 and Pi 3 with the ARMv7 profile.
        if [[ $board = raspberry-pi-[23] && $flavor = rpi-armv7 &&
            ! -s $cache/$archive && -s $cache/ArchLinuxARM-rpi-2-latest.tar.gz ]]; then
            archive=ArchLinuxARM-rpi-2-latest.tar.gz
        fi
        if [[ -z $fallback_archive || -s $cache/$archive ]]; then fetch "$archive"; fi
    fi
    for item in "${extras[@]}"; do fetch "$item"; done
    if [[ -s $cache/$archive ]]; then inventory_archive "$archive"; fi
    if [[ -n $fallback_archive ]] && { [[ ! -s $cache/$archive ]] || ! archive_contains usr/bin/bash; }; then
        log WARNING "Using $fallback_archive and the upstream $board boot package in place of $archive."
        archive=$fallback_archive
        fetch "$archive"
        inventory_archive "$archive"
        for item in "${fallback_kernel_files[@]}"; do
            archive_contains "$item" || die "$archive is missing $item."
        done
        boot_package=$fallback_package
    fi
    for item in usr/bin/bash usr/lib/systemd/systemd; do
        archive_contains "$item" || die "$archive is missing $item. Check the archive and mirror."
    done
    if [[ -n $boot_package ]]; then
        fetch "$boot_package" "${base%/os}"
        inventory_archive "$boot_package"
    fi
    for item in "${archive_files[@]}"; do
        archive_contains "$item" || die "${boot_package:-$archive} is missing $item. Check the archive and mirror."
    done
}

extract_rootfs() {
    log INFO "Extracting $archive"
    bsdtar -xpf "$cache/$archive" -C "$root"
    if [[ -n $boot_package ]]; then
        bsdtar -xpf "$cache/$boot_package" -C "$root" boot/
    fi
}
