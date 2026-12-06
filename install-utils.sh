#!/usr/bin/env bash
set -euo pipefail
# You may need to run these before you can run this script:
# apk update
# apk add bash
# Or on older OpenWRT versions:
# opkg update
# opkg install bash

INSTALL_5G=false
INSTALL_NAS=false
INSTALL_NAS_USB=false
while [ $# -gt 0 ]; do
  case "$1" in
    --5g) INSTALL_5G=true;;
    --nas) INSTALL_NAS=True;;
    --nas-usb)
      INSTALL_NAS=true
      INSTALL_NAS_USB=true
      ;;
  esac
  shift
done

# For dev builds: luci luci-ssl
# bind-host and curl/wget are required for DDNS
# qrencode is required for generating WireGuard QR codes.
PACKAGES=(
  "bash" "bind-host" "curl" "git" "git-http" "htop" "librespeed-go"
  "luci-app-attendedsysupgrade" "luci-app-ddns" "luci-app-https-dns-proxy" "luci-app-snmpd" "luci-app-wol"
  "luci-proto-wireguard" "mosh-server" "nano" "owut" "qrencode" "sudo" "tmux" "wpad-mbedtls" "zsh"
)
# The mwan3 package is for load-balancing between multiple WAN connections.
# QMI is the default mode for Quectel RM520N-GL.
# For MBIM modems, please install luci-proto-mbim.
if [ "$INSTALL_5G" = true ]; then
  PACKAGES+=(
    "kmod-usb-serial" "kmod-usb-serial-option" "luci-app-mwan3" "luci-proto-qmi" "sms-tool"
  )
fi

if [ "$INSTALL_NAS" = true ]; then
  PACKAGES+=(
    "badblocks" "block-mount" "e2fsprogs" "hdparm" "parted"
  )
  if grep ext4 /proc/filesystems; then :; else
    PACKAGES_NAS+=("kmod-fs-ext4")
  fi
  if [ "${INSTALL_NAS_USB}" = true ]; then
    PACKAGES+=(
      # If the storage device is not visible with "ls /dev/sd*" after installing these,
      # then also install kmod-usb-storage-uas.
      "kmod-usb-storage" "usbutils"
    )
  fi
fi

if command -v apk > /dev/null; then
  apk update
  if apk info | grep wpad-basic; then
    apk del wpad-basic*
  fi
  apk add "${PACKAGES[@]}"
else
  opkg update
  if opkg list-installed | grep wpad-basic; then
    opkg remove wpad-basic*
  fi
  opkg install "${PACKAGES[@]}"
fi

# Enable the LibreSpeed service here, if not already enabled.
# The default port is 8989.
# nano /etc/config/librespeed-go

# Allow ";" in the DDNS domain field for updating multiple domains at once.
# A similar issue:
# https://github.com/openwrt/packages/issues/11207
# DDNS_CONFIG="/usr/lib/ddns/dynamic_dns_functions.sh"
# if [ -f "${DDNS_CONFIG}" ]; then
#   sed -i 's/^DNS_CHARSET_DOMAIN="\[@a-zA-Z0-9\._\*-\]"/DNS_CHARSET_DOMAIN="\[@a-zA-Z0-9\._\*;-\]"/g' "${DDNS_CONFIG}"
# fi

echo "A reboot is required to enable the installed packages."
