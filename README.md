# archlinuxarm-installer

Prepare Arch Linux ARM boot media from a Linux host. The installer covers all 61 entries in the Arch Linux ARM platform catalog, including Generic AArch64. https://archlinuxarm.org/platforms

## Usage

Run the script from the checkout. It uses Bash, GNU coreutils, util-linux, e2fsprogs, bsdtar and wget. FAT-based profiles also use dosfstools.

```bash
./src/archlinuxarm-installer --list
./src/archlinuxarm-installer --describe raspberry-pi-4 --variant aarch64
sudo ./src/archlinuxarm-installer -m raspberry-pi-4 --variant aarch64 -b /dev/sdX -d ./images
```

**The install erases the whole device passed to `-b`.** Use `lsblk` to identify the unmounted target. Pass the device itself, such as `/dev/sdb` or `/dev/mmcblk0`. Both hyphenated and underscored board IDs work.

The installer keeps downloaded archives and boot files under `-d`. It accepts existing files in the same directory structure as the upstream `os` directory. Set `ARCHLINUXARM_MIRROR` to an alternate mirror's `os` URL if needed. The default is https://ca.us.mirror.archlinuxarm.org/os

| Platform | Option |
| --- | --- |
| Raspberry Pi 3, 4 and Zero 2 | `--variant armv7` (default) or `--variant aarch64` |
| ASUS Chromebit CS10, ASUS Chromebook Flip C100P and Hisense Chromebook C11 | `--variant vendor` (default) or `--variant mainline` |
| Juno | `--variant r0` (default), `r1` or `r2` |
| ClearFog | `--clearfog-slots pp\|ps\|sp\|ss` selects PCIe (`p`) or mSATA (`s`) for each slot. The default is `pp`. |

## Media and on-board setup

Use `--describe BOARD` to see the required media, selected archive, partition layout and upstream setup instructions.

- Juno and ASUS Chromebit CS10 use USB. Hobbitboard uses eMMC after the vendor's serial download procedure exposes it as USB storage. Where a platform uses full-size SD, use an SD card or a microSD card with an SD adapter.
- ChromeOS devices need Developer Mode and external boot enabled on the device. For other boards that need firmware configuration, boot switches or a serial console, follow the linked board guide.
- DragonBoard 410c needs its bootloader in onboard eMMC. To flash it while preparing the card, connect the board in fastboot mode and add `--flash-fastboot SERIAL`. This invokes the upstream `flashall` script and rewrites the board's eMMC. It requires the host's `fastboot` command.
- For Generic AArch64, supply an empty, mounted target with `-m generic -d ./images --root-directory /path/to/mountpoint`. Configure the board's bootloader for the extracted kernel and device tree. https://archlinuxarm.org/platforms/armv8/generic

The published CuBox-i and ESPRESSObin archives lack a complete root filesystem. The installer uses a complete board archive from the cache when available. Otherwise, it pairs the official generic archive with the upstream board's U-Boot files. The ESPRESSObin fallback configures DHCP on WAN. Set up LAN bridging separately if needed. https://ca.us.mirror.archlinuxarm.org/os/

The original Raspberry Pi remains available as `raspberry_pi` for existing local copies of `ArchLinuxARM-rpi-latest.tar.gz`. Arch Linux ARM discontinued ARMv6 releases in 2022. https://archlinuxarm.org/about

After first boot, initialize the Arch Linux ARM package signing keyring with `pacman-key --init` and `pacman-key --populate archlinuxarm` as root. https://archlinuxarm.org/about/package-signing

## Tests

Run `bash tests/smoke.bash` to check profile resolution and partition tables using temporary image files.
