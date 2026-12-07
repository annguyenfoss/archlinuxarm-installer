# Boot files and raw bootloader placement.

flash_at() {
    local file=$1 offset=$2 limit=${3:-$((start * 512))} size
    size=$(stat -c %s -- "$file")
    (( size > 0 && offset + size <= limit )) || die "Boot file $file does not fit at byte $offset."
    dd if="$file" of="$disk" bs=1M oflag=seek_bytes seek="$offset" conv=notrunc,fsync status=none
}

flash_omap() {
    flash_at "$1/MLO" 131072 262144
    flash_at "$1/u-boot.img" 393216 1179648
}

install_boot_file() {
    local target=$root/boot/$2
    mkdir -p -- "${target%/*}"
    cp -- "$cache/$1" "$target"
}

copy_boot_partition() {
    local mode=$1
    local -a files
    shopt -s nullglob
    files=("$root"/boot/*)
    shopt -u nullglob
    (( ${#files[@]} )) || die "$archive contains no boot files."
    cp -R -- "${files[@]}" "$boot/"
    if [[ $mode = move ]]; then rm -r -- "${files[@]}"; fi
}

add_boot_fstab() {
    local entry=$1
    if ! awk '$1 !~ /^#/ && $2 == "/boot" { found=1 } END { exit !found }' "$root/etc/fstab"; then
        printf '\n%s /boot vfat defaults 0 0\n' "$entry" >> "$root/etc/fstab"
    fi
}

install_extlinux() {
    local uuid
    uuid=$(blkid -s PARTUUID -o value "$root_partition")
    install_boot_file "$boot_path/extlinux.conf" extlinux/extlinux.conf
    sed -i -E "s#root=/dev/mmcblk[0-9]+p1#root=PARTUUID=$uuid#" "$root/boot/extlinux/extlinux.conf"
}

install_boot() {
    local source=$cache/$boot_path size kernel_size dtb
    case "$hook" in
        none) ;;
        espressobin)
            if [[ -n $boot_package ]]; then
                # The generic initramfs has no legacy U-Boot wrapper.
                sed -i -e 's#^ramdisk_addr=.*#ramdisk_addr=0x08000000#' \
                    -e 's#^ramdisk_name=.*#ramdisk_name=/boot/initramfs-linux.img#' \
                    -e 's#\$ramdisk_addr \$fdt_addr#\$ramdisk_addr:\$filesize \$fdt_addr#' \
                    "$root/boot/uEnv.txt"
                mkdir -p -- "$root/etc/systemd/network"
                cat > "$root/etc/systemd/network/10-espressobin-wan.network" <<'WAN'
[Match]
Name=wan

[Network]
DHCP=yes
WAN
            fi
            ;;
        sunxi)
            flash_at "${source}/u-boot-sunxi-with-spl.bin" 8192
            install_boot_file "$boot_path/boot.scr" boot.scr
            ;;
        fuse)
            (cd -- "$root/boot" && /bin/bash -e ./sd_fusing.sh "$disk")
            ;;
        clearfog)
            # The upstream fusing script selects one of four binaries interactively.
            flash_at "$root/boot/u-boot-clearfog.$clearfog_slots.mmc" 512 983040
            flash_at "$root/boot/clearfog.env" 983040
            ;;
        cubox)
            flash_at "$root/boot/SPL" 1024 70656
            flash_at "$root/boot/u-boot.img" 70656
            ;;
        pi)
            copy_boot_partition move
            if [[ $flavor = rpi-aarch64 && $board != raspberry-pi-3 ]]; then
                sed -i 's/mmcblk0/mmcblk1/g' "$root/etc/fstab"
            fi
            ;;
        beagleboard)
            # OMAP ROM expects MLO early in the FAT root directory.
            cp -- "$source/MLO" "$boot/MLO"
            copy_boot_partition move
            cp -- "$source/MLO" "$boot/MLO"
            cp -- "$source/u-boot.img" "$boot/u-boot.img"
            add_boot_fstab /dev/mmcblk0p1
            ;;
        am33x) flash_omap "$root/boot" ;;
        omap)
            flash_omap "$source"
            install_boot_file "$boot_path/boot.scr" boot.scr
            ;;
        xuboot)
            size=$(stat -c %s -- "$source/xuboot.img")
            (( size > 512 && size <= start * 512 )) ||
                die 'ODROID-XU boot image exceeds the reserved boot area.'
            # The upstream image's empty first sector would erase our MBR.
            dd if="$source/xuboot.img" of="$disk" bs=512 skip=1 seek=1 conv=notrunc,fsync status=none
            copy_boot_partition copy
            ;;
        boundary) install_boot_file "$boot_path/boot.scr" boot.scr ;;
        udoo|wandboard)
            flash_at "$source/SPL" 1024 70656
            flash_at "$source/u-boot.img" 70656
            if [[ $hook = wandboard ]]; then install_boot_file "$boot_path/boot.scr" boot.scr; fi
            ;;
        imx-emmc) flash_at "$source/u-boot.imx" 1024 ;;
        usb-armory) flash_at "$root/boot/$boot_path" 1024 ;;
        copy) copy_boot_partition copy ;;
        versatile)
            copy_boot_partition move
            add_boot_fstab /dev/mmcblk0p1
            ;;
        juno)
            copy_boot_partition move
            add_boot_fstab /dev/sda1
            case "${variant:-r0}" in
                r0) dtb=juno.dtb ;;
                r1|r2) dtb=juno-$variant.dtb ;;
            esac
            printf 'Image dtb=dtbs\\arm\\%s console=ttyAMA0,115200n8 root=/dev/sda2 rw rootwait\r\n' \
                "$dtb" > "$boot/startup.nsh"
            ;;
        chromeos)
            wait_for_partition "$first_partition"
            kernel_size=$(stat -c %s -- "$root/boot/vmlinux.kpart")
            (( kernel_size > 0 && kernel_size <= boot_size * 1048576 )) || die 'ChromeOS kernel does not fit its partition.'
            dd if="$root/boot/vmlinux.kpart" of="$first_partition" bs=1M conv=notrunc,fsync status=none
            ;;
        odroid-n2)
            size=$(stat -c %s -- "$source/u-boot.bin.sd.bin")
            (( size > 512 && size <= start * 512 )) ||
                die 'ODROID-N2 boot image exceeds the reserved boot area.'
            dd if="$source/u-boot.bin.sd.bin" of="$disk" bs=512 skip=1 seek=1 conv=notrunc,fsync status=none
            dd if="$source/u-boot.bin.sd.bin" of="$disk" bs=440 count=1 conv=notrunc,fsync status=none
            install_extlinux
            ;;
        odroid-m1)
            flash_at "$source/u-boot-rockchip.bin" 32768
            install_extlinux
            ;;
        rock64)
            flash_at "$source/rksd_loader.img" 32768 8388608
            flash_at "$source/u-boot.itb" 8388608
            install_boot_file "$boot_path/boot.scr" boot.scr
            ;;
        macchiatobin)
            flash_at "$source/flash-image.bin" 2097152
            install_boot_file "$boot_path/boot.scr" boot.scr
            ;;
        dragonboard)
            if [[ -n $fastboot_serial ]]; then
                (cd -- "$root/boot" && ANDROID_SERIAL="$fastboot_serial" /bin/sh -e ./flashall)
            fi
            ;;
        *) die "Unknown boot setup $hook" ;;
    esac
}
