#!/usr/bin/env sh
set -eu

if ! grep "^ssh-tunnel:" /etc/passwd; then
  echo "The ssh-tunnel user already exists."
  exit 1
fi

if command -v opkg > /dev/null; then
  opkg update
  opkg install shadow-useradd
else
  apk update
  apk add shadow-useradd
fi

useradd --shell /bin/false ssh-tunnel
