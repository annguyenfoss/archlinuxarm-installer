# Select a platform and its archive and boot assets.
# Catalog fields: ID, URL path, media, image flavor, layout, first sector,
# boot size in MiB, boot setup, boot asset path or filename, board-side notes.

choose_board() {
    local id
    board=${board//_/-}
    [[ -n $board ]] || die 'Specify a board with -m or use --list.'
    while IFS='|' read -r id page medium flavor layout start boot_size hook boot_path note; do
        if [[ $id = "$board" ]]; then break; fi
    done < "$script_dir/platforms.psv"
    [[ $id = "$board" ]] || die "Unknown board $board. See --list."

    case "$board:${variant}" in
        raspberry-pi-3:armv7|raspberry-pi-4:armv7|raspberry-pi-zero-2:armv7)
            ;;
        raspberry-pi-3:aarch64|raspberry-pi-4:aarch64|raspberry-pi-zero-2:aarch64)
            flavor=rpi-aarch64
            ;;
        asus-chromebit-cs10:mainline|asus-chromebook-flip-c100p:mainline|hisense-chromebook-c11:mainline)
            flavor=armv7-chromebook
            note+=' Install firmware-veyron for Wi-Fi.'
            ;;
        asus-chromebit-cs10:vendor|asus-chromebook-flip-c100p:vendor|hisense-chromebook-c11:vendor)
            ;;
        juno:r0|juno:r1|juno:r2)
            ;;
        *:) ;;
        *) die "Variant $variant is unavailable for $board." ;;
    esac
    if [[ $board = clearfog ]]; then
        clearfog_slots=${clearfog_slots:-pp}
        case "$clearfog_slots" in
            pp|ps|sp|ss) ;;
            *) die 'Specify ClearFog slot types as pp, ps, sp or ss.' ;;
        esac
    elif [[ -n $clearfog_slots ]]; then
        die '--clearfog-slots requires ClearFog.'
    fi
    [[ -z $fastboot_serial || $board = dragonboard-410c ]] || die '--flash-fastboot requires DragonBoard 410c.'
    archive=ArchLinuxARM-${flavor}-latest.tar.gz
    url=https://archlinuxarm.org/platforms/$page
    if [[ $board = raspberry-pi ]]; then url=https://archlinuxarm.org/about; fi
    extras=()
    archive_files=()
    fallback_archive=
    boot_package=
    case "$hook" in
        sunxi) extras=("$boot_path/u-boot-sunxi-with-spl.bin" "$boot_path/boot.scr") ;;
        omap) extras=("$boot_path/MLO" "$boot_path/u-boot.img" "$boot_path/boot.scr") ;;
        beagleboard) extras=("$boot_path/MLO" "$boot_path/u-boot.img") ;;
        boundary) extras=("$boot_path/boot.scr") ;;
        udoo) extras=("$boot_path/SPL" "$boot_path/u-boot.img") ;;
        wandboard) extras=("$boot_path/SPL" "$boot_path/u-boot.img" "$boot_path/boot.scr") ;;
        imx-emmc) extras=("$boot_path/u-boot.imx") ;;
        macchiatobin) extras=("$boot_path/flash-image.bin" "$boot_path/boot.scr") ;;
        odroid-n2) extras=("$boot_path/u-boot.bin.sd.bin" "$boot_path/extlinux.conf") ;;
        odroid-m1) extras=("$boot_path/u-boot-rockchip.bin" "$boot_path/extlinux.conf") ;;
        rock64) extras=("$boot_path/rksd_loader.img" "$boot_path/u-boot.itb" "$boot_path/boot.scr") ;;
        xuboot) extras=("$boot_path/xuboot.img") ;;
        fuse) archive_files=(boot/sd_fusing.sh) ;;
        clearfog) archive_files=("boot/u-boot-clearfog.$clearfog_slots.mmc" boot/clearfog.env) ;;
        cubox)
            archive_files=(boot/SPL boot/u-boot.img boot/boot.scr)
            fallback_archive=ArchLinuxARM-armv7-latest.tar.gz
            fallback_package=armv7h/alarm/uboot-cubox-i-2017.01-1-armv7h.pkg.tar.xz
            fallback_kernel_files=(boot/zImage boot/dtbs/imx6q-cubox-i.dtb boot/dtbs/imx6dl-cubox-i.dtb)
            ;;
        espressobin)
            archive_files=(boot/uEnv.txt)
            fallback_archive=ArchLinuxARM-aarch64-latest.tar.gz
            fallback_package=aarch64/alarm/uboot-espressobin-1.0-1-aarch64.pkg.tar.xz
            fallback_kernel_files=(boot/Image boot/initramfs-linux.img boot/dtbs/marvell/armada-3720-espressobin.dtb)
            ;;
        am33x) archive_files=(boot/MLO boot/u-boot.img) ;;
        usb-armory) archive_files=("boot/$boot_path") ;;
        chromeos) archive_files=(boot/vmlinux.kpart) ;;
        dragonboard) archive_files=(boot/flashall) ;;
    esac
}

describe_board() {
    printf '%s\n' "$board" "$url"
    printf 'Media: %s\nArchive: %s\n' "$medium" "$archive"
    if [[ -n $fallback_archive ]]; then printf 'Fallback: %s with %s\n' "$fallback_archive" "${fallback_package##*/}"; fi
    if [[ $layout = directory ]]; then
        printf 'Extract to the specified mountpoint. Provide boot firmware and configuration for your hardware.\n'
    else
        printf 'Partition layout (512-byte sectors):\n'
        partition_table
        printf 'Boot setup: %s\n' "$hook"
    fi
    if (( ${#extras[@]} )); then printf 'Boot download: %s\n' "${extras[@]}"; fi
    if (( ${#archive_files[@]} )); then printf 'Archive boot file: %s\n' "${archive_files[@]}"; fi
    if [[ -n $note ]]; then printf '%s\n' "$note"; fi
}
