# Download and validate files before altering media.

fetch() {
    local file=$1 destination=$cache/$1
    [[ -s $destination ]] && return
    mkdir -p -- "${destination%/*}"
    download_temp=$(mktemp -- "${destination}.part.XXXXXXXX")
    log INFO "Downloading ${mirror%/}/$file"
    wget --no-verbose --output-document="$download_temp" -- "${mirror%/}/$file" ||
        die "Could not download $file. Check the mirror or supply it in $cache."
    [[ -s $download_temp ]] || die "Empty download for $file."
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

prepare_assets() {
    local item
    if [[ $board = raspberry-pi ]]; then
        [[ -s $cache/$archive ]] || die "The legacy Pi requires a local $archive in $cache."
    else
        # The older name still works for Pi 2 and Pi 3 with the ARMv7 profile.
        if [[ $board = raspberry-pi-[23] && $flavor = rpi-armv7 &&
            ! -s $cache/$archive && -s $cache/ArchLinuxARM-rpi-2-latest.tar.gz ]]; then
            archive=ArchLinuxARM-rpi-2-latest.tar.gz
        fi
        fetch "$archive"
    fi
    for item in "${extras[@]}"; do fetch "$item"; done
    log INFO "Checking $archive"
    bsdtar -tf "$cache/$archive" > "$workdir/archive" ||
        die "Could not read $cache/$archive. Replace the invalid archive and retry."
    for item in usr/bin/bash usr/lib/systemd/systemd "${archive_files[@]}"; do
        if ! archive_contains "$item"; then
            die "$archive is missing $item. Check the archive and mirror."
        fi
    done
}
