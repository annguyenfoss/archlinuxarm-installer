# Native ARM Linux install matrix

Research snapshot from 2026-12-07. Each row describes one distro or a separately published installer path for the named device. Follow the linked source for the required firmware, boot files, image, and install steps. The sources include official images, community guides, and boot reports. No installs were tested on physical hardware for this survey.

A generic ARM64 download alone does not establish an install path for a specific device. The matrix covers the paths found for the models surveyed. Point releases and desktop or Lite editions normally share a row. Ubuntu Concept has its own row because it uses a separate installer and hardware enablement packages. Arch Linux ARM and the Arch Linux AArch64 community port are separate projects.

See [Arch Linux ARM boot requirements and project status](arch-linux-arm-boot-and-project-status.md) for the difference between userspace, boot support, and a distro’s published platform list.

| Device | ARM Linux variant |
| --- | --- |
| **Raspberry Pi 5** | Raspberry Pi OS 64-bit — https://www.raspberrypi.com/software/operating-systems/ |
| | Raspberry Pi OS 32-bit — https://www.raspberrypi.com/software/operating-systems/ |
| | Ubuntu ARM64 — https://ubuntu.com/hardware/docs/boards/how-to/ubuntu_supported/raspberry-pi/ |
| | Debian ARM64 (testing or unstable image) — https://wiki.debian.org/RaspberryPiImages |
| | Armbian — https://armbian.com/vendors/rpi-foundation |
| | Arch Linux ARM (manual install) — https://kiljan.org/2023/11/24/arch-linux-arm-on-a-raspberry-pi-5-model-b/ |
| | Arch Linux AArch64 community port — https://docs-23f62a.archlinux.page/aarch64/ |
| | EndeavourOS ARM — https://endeavouros.com/endeavouros-arm/ |
| | Fedora ARM64 (community image) — https://discussion.fedoraproject.org/t/raspberry-pi-5-images-for-fedora-44/183204 |
| | AlmaLinux ARM64 — https://github.com/AlmaLinux/raspberry-pi |
| | openSUSE Tumbleweed ARM64 — https://news.opensuse.org/2025/11/04/raspberrypi5-opensuse/ |
| | Alpine Linux AArch64 — https://www.alpinelinux.org/downloads/ |
| | Void Linux AArch64 — https://docs.voidlinux.org/installation/guides/arm-devices/raspberry-pi.html |
| | NixOS AArch64 — https://wiki.nixos.org/wiki/Raspberry_Pi_5 |
| | Gentoo ARM64 (manual install) — https://emirror.d0a.io/wiki/wiki.gentoo.org/wiki/How_to_install_Gentoo_on_Raspberry_Pi_5.html |
| | Slackware AArch64 — https://docs.slackware.nl/slackwarearm%3Ainst_sa64_rpi_generic |
| | DietPi ARM64 — https://dietpi.com/docs/hardware/ |
| | Kali Linux ARM64 — https://www.kali.org/docs/arm/raspberry-pi-5/ |
| | RaspEX — https://raspex.exton.se/ |
| | RaspArch — https://sourceforge.net/projects/rasparch/ |
| | LibreELEC — https://libreelec.tv/downloads/?platform=raspberry |
| | Batocera — https://www.batocera.org/download/table |
| | Recalbox — https://www.recalbox.com/download/rpi/rpi5_64 |
| | Lakka — https://www.lakka.tv/get/linux/rpi/ |
| | OpenWrt — https://firmware-selector.openwrt.org/?id=rpi-5&target=bcm27xx%2Fbcm2712&version=24.10.5 |
| | Home Assistant OS — https://www.home-assistant.io/installation/raspberrypi/ |
| **Raspberry Pi 500+** | Raspberry Pi OS 64-bit — https://www.raspberrypi.com/documentation/computers/getting-started.html |
| | Armbian — https://armbian.com/vendors/rpi-foundation |
| | NixOS AArch64 — https://wiki.nixos.org/wiki/Raspberry_Pi_5 |
| | Alpine Linux AArch64 (Imager lists a shared Pi 5 family image) — https://downloads.raspberrypi.com/os_list_imagingutility_v4.json |
| | DietPi ARM64 (Imager lists a shared Pi 5 family image) — https://downloads.raspberrypi.com/os_list_imagingutility_v4.json |
| | Lubuntu ARM64 (community install walkthrough) — https://www.youtube.com/watch?v=dMTF6-jEfLk |
| **Orange Pi 5 Plus** | Orange Pi OS (Arch) — https://orangepi.net/wp-content/uploads/2023/07/OrangePi_5_Plus_RK3588_user-manual_v1.5.1.pdf |
| | Debian ARM64 (vendor image) — https://orangepi.net/wp-content/uploads/2023/07/OrangePi_5_Plus_RK3588_user-manual_v1.5.1.pdf |
| | Ubuntu ARM64 (vendor image) — https://orangepi.net/wp-content/uploads/2023/07/OrangePi_5_Plus_RK3588_user-manual_v1.5.1.pdf |
| | Armbian — https://armbian.com/boards/orangepi5-plus |
| | Arch Linux ARM (community build) — https://github.com/7Ji/orangepi5-archlinuxarm |
| | Arch Linux AArch64 community port — https://docs-23f62a.archlinux.page/aarch64/ |
| | Ubuntu Rockchip (archived community project) — https://github.com/Joshua-Riek/ubuntu-rockchip/releases |
| | NixOS AArch64 — https://wiki.nixos.org/wiki/NixOS_on_ARM/Orange_Pi_5_Plus |
| | DietPi ARM64 — https://dietpi.com/docs/hardware/ |
| | OpenWrt (vendor image) — https://orangepi.net/wp-content/uploads/2023/07/OrangePi_5_Plus_RK3588_user-manual_v1.5.1.pdf |
| | openFyde (Chromium OS based) — https://github.com/openFyde/overlay-orangepi5-openfyde/releases |
| | LibreELEC (nightly image) — https://builder-02.libreelec.tv/13.0/Rockchip/ |
| | Batocera — https://www.batocera.org/download/table |
| | ROCKNIX — https://releases.rocknix.org/?release_id=195412676 |
| **Radxa ROCK 5B** | Radxa OS (vendor Debian build) — https://docs.radxa.com/en/rock5/rock5b/download |
| | Armbian — https://armbian.com/boards/rock-5b |
| | Arch Linux ARM (community installer) — https://github.com/kwankiu/archlinux-installer |
| | Arch Linux AArch64 community port — https://docs-23f62a.archlinux.page/aarch64/ |
| | RebornOS ARM (beta image) — https://wiki.radxa.com/Rock5/downloads |
| | Ubuntu Rockchip (archived community project) — https://github.com/Joshua-Riek/ubuntu-rockchip/releases |
| | NixOS AArch64 — https://wiki.nixos.org/wiki/NixOS_on_ARM/Radxa_ROCK5_Model_B |
| | DietPi ARM64 — https://dietpi.com/docs/hardware/ |
| | Radxa Yocto Linux (build from source) — https://docs.radxa.com/en/rock5/rock5b/other-os/yocto |
| | OpenWrt — https://docs.radxa.com/en/rock5/rock5b/other-os/openwrt/install-os |
| | FydeOS (Chromium OS based) — https://fydeos.io/download/device/rock5b-fydeos/ |
| | openFyde (Chromium OS based) — https://openfyde.org/ |
| | LibreELEC (nightly image) — https://builder-02.libreelec.tv/13.0/Rockchip/ |
| | Batocera — https://www.batocera.org/download/table |
| | ROCKNIX — https://releases.rocknix.org/?release_id=195412676 |
| **Radxa ROCK 5B+** | Radxa OS (vendor Debian build) — https://github.com/radxa-build/rock-5b-plus/releases |
| | Armbian — https://armbian.com/boards/rock-5b-plus |
| | DietPi ARM64 (community boot report using the 5B image) — https://www.reddit.com/r/dietpi/comments/1ntpvhl |
| | OpenWrt — https://docs.radxa.com/en/rock5/rock5b/other-os/openwrt/install-os |
| | FydeOS (Chromium OS based) — https://fydeos.io/download/device/rock5b-fydeos/ |
| | openFyde (Chromium OS based) — https://openfyde.org/ |
| | Batocera — https://www.batocera.org/download/table |
| | ROCKNIX — https://releases.rocknix.org/?release_id=195412676 |
| **Radxa Orion O6** | Radxa OS (vendor Debian build) — https://docs.radxa.com/en/orion/download |
| | Debian 13 ARM64 (manual install with CIX drivers) — https://docs.radxa.com/en/orion/download#debian-13 |
| | Ubuntu ARM64 — https://docs.radxa.com/en/orion/o6 |
| | Armbian — https://armbian.com/boards/radxa-orion-o6 |
| | Fedora AArch64 — https://fedoraproject.org/wiki/Architectures/ARM/CD8180 |
| | Red Hat Enterprise Linux 9.5 ARM64 (SystemReady test) — https://dl.radxa.com/orion/o6/images/bios/SystemReady/240411/arm-systemready-sr-certification-radxa_sz.pdf |
| | SUSE Linux Enterprise Server 15 SP6 ARM64 (SystemReady test) — https://dl.radxa.com/orion/o6/images/bios/SystemReady/240411/arm-systemready-sr-certification-radxa_sz.pdf |
| | FnNAS fnOS ARM (public beta) — https://docs.radxa.com/en/orion/download#fnnas-fnos |
| **Mac mini M1 / M2** | Fedora Asahi Remix — https://asahilinux.org/fedora/#device-support |
| | Asahi Alarm (Arch Linux ARM) — https://asahi-alarm.org/ |
| | Debian with Asahi packages (Bananas Team installer) — https://wiki.debian.org/InstallingDebianOn/Apple/M1 |
| | Ubuntu Asahi — https://github.com/UbuntuAsahi/ubuntu-asahi |
| | NixOS on Asahi — https://wiki.nixos.org/wiki/NixOS_on_ARM/Apple_Silicon_Macs |
| | Gentoo with Asahi (manual install) — https://emirror.d0a.io/wiki/wiki.gentoo.org/wiki/Project_Asahi/Guide.html |
| | Void Linux with Asahi — https://docs.voidlinux.org/installation/guides/arm-devices/apple-silicon.html |
| **MacBook Air M1 / M2** | Fedora Asahi Remix — https://asahilinux.org/fedora/#device-support |
| | Asahi Alarm (Arch Linux ARM) — https://asahi-alarm.org/ |
| | Debian with Asahi packages (Bananas Team installer) — https://wiki.debian.org/InstallingDebianOn/Apple/M1 |
| | Ubuntu Asahi — https://github.com/UbuntuAsahi/ubuntu-asahi |
| | NixOS on Asahi — https://wiki.nixos.org/wiki/NixOS_on_ARM/Apple_Silicon_Macs |
| | Gentoo with Asahi (manual install) — https://emirror.d0a.io/wiki/wiki.gentoo.org/wiki/Project_Asahi/Guide.html |
| | Void Linux with Asahi — https://docs.voidlinux.org/installation/guides/arm-devices/apple-silicon.html |
| **MacBook Air M3** | Fedora Asahi Remix 45 — https://fedoramagazine.org/fedora-asahi-remix-45-is-now-available/ |
| | Arch Linux ARM with Asahi (community install guide) — https://github.com/notvcto/dusky-asahi/ |
| **MacBook Pro M3 / M3 Pro / M3 Max** | Fedora Asahi Remix 45 — https://fedoramagazine.org/fedora-asahi-remix-45-is-now-available/ |
| | Arch Linux ARM with Asahi (community guide for M3 Macs) — https://github.com/notvcto/dusky-asahi/ |
| **ThinkPad T14s Gen 6 (Snapdragon X Elite)** | Ubuntu ARM64 — https://discourse.ubuntu.com/t/faq-ubuntu-25-04-25-10-on-snapdragon-x-elite/61016 |
| | Ubuntu Concept Snapdragon Edition — https://discourse.ubuntu.com/t/ubuntu-concept-26-10-snapdragon-edition/88518 |
| | Fedora Workstation ARM64 — https://fedoraproject.org/wiki/Snapdragon_WoA_Laptop_Install |
| | Debian 13 ARM64 (manual install) — https://wiki.debian.org/InstallingDebianOn/Thinkpad/T14s_Gen6_Snapdragon |
| | NixOS AArch64 (community configuration) — https://github.com/kuruczgy/x1e-nixos-config/ |
| **Lenovo Yoga Slim 7x (Snapdragon X Elite)** | Ubuntu ARM64 — https://discourse.ubuntu.com/t/faq-ubuntu-25-04-25-10-on-snapdragon-x-elite/61016 |
| | Ubuntu Concept Snapdragon Edition — https://discourse.ubuntu.com/t/ubuntu-concept-26-10-snapdragon-edition/88518 |
| | Fedora Workstation ARM64 — https://fedoraproject.org/wiki/Yoga_Slim7x |
| | NixOS AArch64 (community configuration) — https://github.com/kuruczgy/x1e-nixos-config/ |
| | Omarchy ARM64 (nightly installer) — https://github.com/omacom/omarchy/discussions/11823 |
| **Dell XPS 13 9345 (Snapdragon X Elite)** | Ubuntu ARM64 — https://discourse.ubuntu.com/t/faq-ubuntu-25-04-25-10-on-snapdragon-x-elite/61016 |
| | Ubuntu Concept Snapdragon Edition — https://discourse.ubuntu.com/t/ubuntu-concept-26-10-snapdragon-edition/88518 |
| | Fedora Workstation ARM64 — https://fedoraproject.org/wiki/Snapdragon_WoA_Laptop_Install |
| | Arch Linux AArch64 community port — https://docs-23f62a.archlinux.page/aarch64/ |
| | Artix Linux AArch64 (manual community install) — https://github.com/thinkoid/artix-xps13-9345/blob/master/doc/artix-on-xps13-9345.md |
| | Lyona (Arch based) — https://dwm.technicks89.com/install.html |
| **ASUS Zenbook A14 UX3407NA (Snapdragon X2 Elite)** | Ubuntu 26.10 ARM64 (early support) — https://documentation.ubuntu.com/release-notes/26.10/ |
| | Ubuntu Concept Snapdragon Edition (preview) — https://discourse.ubuntu.com/t/ubuntu-concept-26-10-snapdragon-edition/88518 |
| | NixOS AArch64 (custom installer) — https://github.com/chrispouliot/linux-zenbook-a14-arm |
| | Arch Linux ARM (community install) — https://github.com/chrispouliot/linux-zenbook-a14-arm |
| **ASUS Zenbook A16 UX3607 (Snapdragon X2)** | Ubuntu Concept Snapdragon Edition (preview) — https://discourse.ubuntu.com/t/ubuntu-concept-26-10-snapdragon-edition/88518 |
| | Fedora Workstation ARM64 (community boot report with patched kernel) — https://www.reddit.com/r/snapdragon/comments/1widjkt/ubuntu_working_on_a16mostly/ |
| **Lenovo Yoga Slim 7x Gen 11 (Snapdragon X2)** | Ubuntu 26.10 ARM64 (early support) — https://documentation.ubuntu.com/release-notes/26.10/ |
| | Ubuntu Concept Snapdragon Edition (preview) — https://discourse.ubuntu.com/t/ubuntu-concept-26-10-snapdragon-edition/88518 |
| **HP EliteBook X G2q (Snapdragon X2)** | Ubuntu 26.10 ARM64 (early support) — https://documentation.ubuntu.com/release-notes/26.10/ |
| | Ubuntu Concept Snapdragon Edition (preview) — https://discourse.ubuntu.com/t/ubuntu-concept-26-10-snapdragon-edition/88518 |
| **ThinkPad T14s Gen 7 (Snapdragon X2)** | Ubuntu Concept Snapdragon Edition (preview) — https://discourse.ubuntu.com/t/ubuntu-concept-26-10-snapdragon-edition/88518 |

## Install details worth distinguishing

- Raspberry Pi 500+ ships with Raspberry Pi OS on its SSD. Some third-party images are tagged for the Pi 5 family in Imager without naming the 500+ separately. The catalog also lists specialized images for audio, 3D printing, signage, and home automation. https://www.raspberrypi.com/documentation/computers/getting-started.html and https://downloads.raspberrypi.com/os_list_imagingutility_v4.json
- Orion O6 exposes UEFI. Its SystemReady certificate records distributions used during compliance testing, while Radxa’s download page includes vendor images and a manual Debian 13 setup. https://docs.radxa.com/en/orion/download
- The Asahi installation process sets up Apple Silicon boot support. Fedora Asahi Remix 45 adds support for M3, M3 Pro, and M3 Max. Other Asahi-based distros maintain their own hardware coverage. https://asahilinux.org/docs/alt/boot-process-guide/ and https://fedoramagazine.org/fedora-asahi-remix-45-is-now-available/
- On Snapdragon laptops, the exact model and generation determine the available device tree and firmware. Ubuntu Concept notes that some machines require firmware extracted from an existing Windows install. Canonical announced certified Snapdragon X2 images targeted for 2027. https://discourse.ubuntu.com/t/ubuntu-concept-26-10-snapdragon-edition/88518 and https://canonical.com/blog/ubuntu-coming-soon-to-qualcomm-snapdragon-x2-series-platforms
