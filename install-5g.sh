#!/usr/bin/env sh
set -eu

# Run install-utils.sh first before running this script.

# MODEL="$(< /tmp/sysinfo/model)"
# if [ "${MODEL}" = "Bananapi BPI-R4" ]; then

opkg update

# Add and configure IceG repository
grep -q IceG_repo /etc/opkg/customfeeds.conf || echo 'src/gz IceG_repo https://github.com/4IceG/Modem-extras/raw/main/myrepo' >> /etc/opkg/customfeeds.conf
wget "https://github.com/4IceG/Modem-extras/raw/main/myrepo/IceG-repo.pub" -O /tmp/IceG-repo.pub
opkg-key add /tmp/IceG-repo.pub
opkg update

# https://github.com/4IceG/luci-app-3ginfo-lite
opkg install luci-app-3ginfo-lite

echo "A reboot is required to enable the installed packages."
