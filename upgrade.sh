#!/usr/bin/env sh
set -eu

if command -v opkg > /dev/null; then
  opkg update
  opkg install owut
  # The packages installed from outside the OpenWRT repositories cannot be included in the image.
  UNAVAILABLE_INSTALLED="$(opkg list-installed | grep luci-app-3ginfo-lite)"
else
  apk update
  # On OpenWRT 25.12 and later, owut is installed by default.
  UNAVAILABLE_INSTALLED="TODO"
fi

if [ "${UNAVAILABLE_INSTALLED}" -ne 0 ]; then
  owut upgrade --remove luci-app-3ginfo-lite
else
  owut upgrade
fi
