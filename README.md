# OpenWRT scripts
[OpenWRT](https://openwrt.org/)
is a free and highly versatile router firmware.


## Devices
- Banana Pi BPI-R4: [wiki](https://wiki.banana-pi.org/Banana_Pi_BPI-R4),
  [docs](https://docs.banana-pi.org/en/BPI-R4/BananaPi_BPI-R4),
  [OpenWRT](https://openwrt.org/inbox/toh/sinovoip/bananapi_bpi-r4),
  [Amazon.de](https://www.amazon.de/-/en/gp/product/B0DFCTLXJC/),
  [Youyeetoo](https://www.youyeetoo.com/search/?Keyword=BPI-R4)
  - My go-to device for OpenWRT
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
  - [Jumbo frames are not supported. (Max. MTU is 2000.)](https://forum.banana-pi.org/t/bpi-r4-10gbe-sfp-mtu-only-support-2k/23861)
- Xiaomi Mi Router 3G v1:
  [AliExpress](https://www.aliexpress.com/item/32837907107.html),
  [OpenWRT](https://openwrt.org/toh/xiaomi/mir3g)
  - I'm using one of these to extend my Wi-Fi range
  - Wi-Fi 5 (802.11ac) and WPA3
  - 3x 1 Gbps Ethernet
  - Flashable over serial
  - No longer available
  - v2 is a completely different device with a lot worse hardware


## Instructions for 5G connectivity
- [Reddit discussion on building a 5G modem/router with OpenWRT](https://www.reddit.com/r/openwrt/comments/1bsb1qw/crafting_the_perfect_5g_modemrouter_with_openwrt/)
- [OpenWRT documentation for QMI/MBIM modems](https://openwrt.org/docs/guide-user/network/wan/wwan/ltedongle)
