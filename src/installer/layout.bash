# Partition table definitions for sfdisk.

partition_table() {
    case "$layout" in
        ext4|ext4-legacy)
            printf 'label: dos\nstart=%s, type=83\n' "$start"
            ;;
        fat|fat16)
            printf 'label: dos\nstart=%s, size=%s, type=c' "$start" "$((boot_size * 2048))"
            if [[ $layout = fat16 ]]; then printf ', bootable'; fi
            printf '\ntype=83\n'
            ;;
        esp)
            printf 'label: gpt\nstart=%s, size=%s, type=U, name=ESP\nstart=%s, type=L\n' \
                "$start" "$((boot_size * 2048))" "$((start + boot_size * 2048))"
            ;;
        chromeos)
            # ChromeOS priority 10, tries 5, successful 1.
            printf 'label: gpt\nstart=%s, size=%s, type=FE3A2A5D-4F32-41A7-B725-ACCC3285A309, name=Kernel, attrs="GUID:49,51,52,54,56"\n' \
                "$start" "$((boot_size * 2048))"
            printf 'start=%s, type=EBD0A0A2-B9E5-4433-87C0-68B6B72699C7, name=Root\n' \
                "$((start + boot_size * 2048))"
            ;;
    esac
}
