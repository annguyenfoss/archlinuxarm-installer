#!/bin/bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
installer=./src/archlinuxarm-installer
scratch=$(mktemp -d)
trap 'rm -r -- "$scratch"' EXIT

"$installer" --list > "$scratch/boards"
test "$(sort -u "$scratch/boards" | wc -l)" = "$(wc -l < "$scratch/boards")"
while IFS='|' read -r board page _ flavor _; do
    plan=$("$installer" --describe "${board//-/_}")
    test "${plan%%$'\n'*}" = "$board"
    grep -Fqx "Archive: ArchLinuxARM-$flavor-latest.tar.gz" <<< "$plan"
    if [[ $board != raspberry-pi ]]; then
        grep -Fqx "https://archlinuxarm.org/platforms/$page" <<< "$plan"
    fi
done < src/platforms.psv
diff -u <(cut -d '|' -f 1 src/platforms.psv) "$scratch/boards"

plan=$("$installer" --describe raspberry-pi-4 --variant aarch64)
grep -Fqx 'Archive: ArchLinuxARM-rpi-aarch64-latest.tar.gz' <<< "$plan"
if "$installer" --describe raspberry-pi-2 --variant aarch64 > /dev/null 2>&1; then
    printf 'Pi 2 accepted the AArch64 variant.\n' >&2
    exit 1
fi

source src/installer/layout.bash
image=$scratch/disk.img
for layout in fat16 esp chromeos; do
    case "$layout" in
        fat16) start=63 boot_size=100 ;;
        esp) start=2048 boot_size=512 ;;
        chromeos) start=8192 boot_size=32 ;;
    esac
    truncate -s 0 "$image"
    truncate -s 768M "$image"
    partition_table | sfdisk --quiet "$image"
    sfdisk --verify "$image" > /dev/null
    sfdisk --dump "$image" > "$scratch/layout"
    grep -Eq "start= *$start, size= *$((boot_size * 2048))," "$scratch/layout"
    case "$layout" in
        fat16) grep -Fq 'type=c, bootable' "$scratch/layout" ;;
        esp) grep -Fq 'C12A7328-F81F-11D2-BA4B-00A0C93EC93B' "$scratch/layout" ;;
        chromeos) grep -Fq 'attrs="GUID:49,51,52,54,56"' "$scratch/layout" ;;
    esac
done

printf 'Platform and disk layout smoke checks passed.\n'
