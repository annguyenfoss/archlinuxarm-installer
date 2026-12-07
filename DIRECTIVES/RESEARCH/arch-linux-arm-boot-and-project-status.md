# Arch Linux ARM boot requirements and project status

Research snapshot from 2026-12-07. The discussion covered native installs on ARM hardware, including documented community ports and experimental routes.

## ARM distribution support

Dozens of Linux distributions publish ARM builds. There is no authoritative total because counts vary with the inclusion of derivatives, community ports, and appliance distributions. Examples include Debian, Ubuntu, Fedora, Alpine, openSUSE, Arch Linux ARM, Raspberry Pi OS, and Armbian.

Architecture comparison: https://eylenburg.github.io/linux_comparison.htm

## What an installer needs from the platform

| Layer | What must match |
|---|---|
| Userspace and root filesystem | The CPU instruction set and ABI, such as ARMv7 hard-float or AArch64. Boards with compatible CPUs can share much of the same userspace. |
| Firmware and bootloader | The platform’s boot protocol, required files or storage offsets, and any early initialization that the firmware leaves to a bootloader. |
| Hardware description | The device tree for the exact model, or working ACPI tables provided by firmware. The kernel needs this information for devices that cannot enumerate themselves. |
| Kernel and firmware packages | The drivers and firmware needed to boot and operate the hardware, especially the storage controller and other devices used by the installer. A single kernel can support many boards. |

Typical x86 PCs share BIOS or UEFI boot conventions, and ACPI and PCI provide much of the hardware description and discovery. A generic installer can therefore use a common boot path. Many ARM boards, including Raspberry Pi and Cubieboard models, have distinct boot requirements. Matching the CPU architecture alone does not make their full SD-card images interchangeable.

ARM machines can also use a PC-style installer. An ARM64 machine with compatible UEFI firmware, hardware description, and drivers can boot a generic ARM64 installer. The Radxa Orion O6 is an example of an ARM board designed around UEFI. Ubuntu also documents how its generic ARM64 ISO can boot selected Snapdragon laptops by supplying the necessary device trees, even though those laptops do not supply them through firmware.

- Generic Arch Linux ARM AArch64 root filesystem and mainline kernel: https://archlinuxarm.org/platforms/armv8/generic
- Debian ARM64 hardware and installer requirements: https://www.debian.org/releases/trixie/arm64/ch02s01.en.html
- Ubuntu’s ARM boot and device tree notes: https://discourse.ubuntu.com/t/ubuntu-on-arm-summer-26-update/84872
- Orion O6 firmware and Linux setup: https://radxa.com/products/orion/o6/

For this repository, the distinction matters because the existing installer targets block devices and selects a board model. A reusable root filesystem can be paired with model-specific boot preparation. A documented distro install path on a device is separate from support in this repository.

## Arch Linux ARM maintenance and board documentation

The project was still publishing packages at the time of research. Its generic AArch64 kernel package showed a build dated 2026-12-06. The public forum was quieter, with recent development, package, and kernel discussions in late November alongside sections with long gaps. A user report described a package update stall in 2025. These observations do not establish a sustained decline in contributors, users, or maintenance.

The published platform list still included the Raspberry Pi 4 and Zero 2, with no dedicated Raspberry Pi 5 entry. It also listed older devices such as Cubieboard, Rock64, and ODROID-M1. The exact date of the most recent board addition was not established. Board documentation and package support can move at different speeds.

- Platform list: https://archlinuxarm.org/platforms
- AArch64 kernel package and build metadata: https://archlinuxarm.org/packages/aarch64/linux-aarch64
- Package build recipe repository: https://github.com/archlinuxarm/PKGBUILDs
- Project forum: https://archlinuxarm.org/forum/
- Report of the 2025 package update stall: https://www.reddit.com/r/archlinux/comments/1odhe33/arch_linux_arm_no_package_updates_since_mid/

## Raspberry Pi 5 and Arch Linux ARM

A native install is documented. One community procedure starts with the Raspberry Pi AArch64 root filesystem and replaces its U-Boot and mainline kernel setup with the Raspberry Pi kernel package, `linux-rpi`, which the Pi firmware boots directly. Arch Linux ARM publishes that kernel and the firmware packages through its repositories, so the installed system can update them through `pacman`.

The guide dates from 2023. Verify its package names, boot configuration, and partition references against the current tarball before turning the procedure into an installer profile. The Pi 4 platform instructions describe a U-Boot installation. The current generic `linux-aarch64` package separately documents a Pi 5 boot stub dependency for the mainline kernel route. These are different boot paths.

- Pi 5 community installation guide: https://kiljan.org/2023/11/24/arch-linux-arm-on-a-raspberry-pi-5-model-b/
- Pi 4 platform instructions and Raspberry Pi AArch64 tarball name: https://archlinuxarm.org/platforms/armv8/broadcom/raspberry-pi-4
- Raspberry Pi vendor kernel package: https://archlinuxarm.org/packages/aarch64/linux-rpi
- Generic kernel and Pi 5 boot stub: https://archlinuxarm.org/packages/aarch64/linux-aarch64
