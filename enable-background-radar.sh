#!/usr/bin/env sh
set -eu

# Enable Wi-Fi background radar for the MT7996 chipset of the BPI-R4.
uci set wireless.default_radio1.background_radar=1
uci set wireless.default_radio2.background_radar=1
uci commit wireless
