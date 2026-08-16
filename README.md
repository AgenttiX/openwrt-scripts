# OpenWRT scripts
[OpenWRT](https://openwrt.org/)
is a free and highly versatile router firmware.


## Devices
### Banana Pi BPI-R4
[wiki](https://wiki.banana-pi.org/Banana_Pi_BPI-R4),
[docs](https://docs.banana-pi.org/en/BPI-R4/BananaPi_BPI-R4),
[OpenWRT](https://openwrt.org/inbox/toh/sinovoip/bananapi_bpi-r4),
[Amazon.de](https://www.amazon.de/-/en/gp/product/B0DFCTLXJC/),
[Youyeetoo](https://www.youyeetoo.com/search/?Keyword=BPI-R4),
[Geizhals](https://geizhals.eu/banana-pi-r4-router-board-bpi-r4-a3465459.html)
- This has been my go-to device for OpenWRT
- There are versions with 4 GB and 8 GB RAM.
  - Stock OpenWRT exposes only 4 GB of RAM, and using the full 8 GB requires a
    [custom variant of OpenWRT](https://github.com/woziwrt/bpi-r4-deploy).
    This same variant can be used to run UniFi Network Application + UniFi Protect on the 8 GB model.
- Wi-Fi 7 and WPA3 (over 1 Gbps Wi-Fi)
  - However, the Wi-Fi chip (BE14) has a low emission power and therefore a short range.
    In my experience, 2-3 indoor walls are sufficient to block the signal
    for clients with small antennas such as ESP8266 based IoT devices.
    Please see the [OpenWRT page](https://openwrt.org/inbox/toh/sinovoip/bananapi_bpi-r4#optional_improvements)
    for details.
- 2x 10 Gbps SFP+ ports
- Can be powered over USB-c, so you can also use the device on the go.
- Firmware is easy to install, as you can boot the device from an SD card.
- M.2 slot for 5G modem. My recommendation is the
  [Quectel RM520N-GL](https://agx.fi/it/networking.html#quectel-rm520n-gl),
  which can be enabled with the `install-5g.sh` script of this repository.
- Can be used as a NAS or a small general-purpose server thanks to its M.2 SSD slot and USB 3.0 port.
  (The M.2 SSD and 5G modem can be installed simultaneously.)
- Serial console is easily accessible for debugging and initial installation of the firmware.
  - Default baud rate is 115200
- [Jumbo frames are not supported. (Max. MTU is 2000.)](https://forum.banana-pi.org/t/bpi-r4-10gbe-sfp-mtu-only-support-2k/23861)
- Building the device
  - Ensure that the miniPCIe slot 12V power switch is on, as this is necessary for the Wi-Fi module.
- OpenWRT installation
  - Write the OpenWRT installation image to a microSD card
  - Connect the microSD card in the router
  - Set the physical boot switches to boot from the microSD card
  - Connect the included USB serial adapter to the debug pins
  - Boot the router from the microSD card
  - Install OpenWRT image to the NAND
  - Remove the microSD card and boot the router from the NAND
  - Restore factory settings from the serial boot menu (just in case)
  - Install OpenWRT to the eMMC
  - Boot the router from the eMMC
  - Restore factory settings from the serial boot menu (just in case)
  - Boot OpenWRT from the eMMC
  - Upgrade OpenWRT from the web interface using attended sysupgrade
    - Do not save the configuration when upgrading (just in case)


### Banana Pi BPI-R4 Pro
[docs](https://docs.banana-pi.org/en/BPI-R4_Pro/BananaPi_BPI-R4_Pro),
[Amazon.de](https://www.amazon.de/-/en/youyeetoo-Banana-MT7988A-OpenWRT-Gateway/dp/B0GWD66VJP),
[Youyeetoo](https://www.youyeetoo.com/products/banana-pi-bpi-r4-pro-wifi-7-router-board?VariantsId=13167)
- 2x 10 Gbps SFP+ / RJ45 ports
  - When deciding between BPI-R4 and BPI-R4 Pro,
    include the possible need of RJ45-SFP+ adapters for BPI-R4 in your cost calculations.
- 4x 2.5 Gbps RJ45 ports
- More M.2 slots


### Xiaomi Mi Router 3G v1:
~~[AliExpress](https://www.aliexpress.com/item/32837907107.html)~~,
[OpenWRT](https://openwrt.org/toh/xiaomi/mir3g)
- No longer available
- I'm using one of these to extend my Wi-Fi range
- Wi-Fi 5 (802.11ac) and WPA3
- 3x 1 Gbps Ethernet
- Flashable over serial
- v2 is a completely different device with a lot worse hardware


## Using OpenWRT as a NAS
- Attach the disk
- Install packages with [`install-utils.sh`](./install-utils.sh)
- Format the disk with `parted`
  - `parted /dev/sda` (or whatever is the name of your disk)
  - `mklabel gpt`
  - `mkpart primary ext4 0% 100%`
    - [Using 0% as the partition start ensures correct alignment](https://wiki.archlinux.org/title/Parted#Alignment)
  - `align-check optimal 1`
  - `quit`


## Instructions for 5G connectivity
- [Reddit discussion on building a 5G modem/router with OpenWRT](https://www.reddit.com/r/openwrt/comments/1bsb1qw/crafting_the_perfect_5g_modemrouter_with_openwrt/)
- [OpenWRT documentation for QMI/MBIM modems](https://openwrt.org/docs/guide-user/network/wan/wwan/ltedongle)
