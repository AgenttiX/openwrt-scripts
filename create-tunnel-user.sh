#!/usr/bin/env sh
set -eu

TUNNEL_USER="ssh-tunnel"

if ! grep "^${TUNNEL_USER}:" /etc/passwd; then
  echo "The ${TUNNEL_USER} user already exists."
  exit 1
fi

if ! command -v "useradd" > /dev/null; then
  if command -v opkg > /dev/null; then
    opkg update
    opkg install shadow-useradd
  else
    apk update
    apk add shadow-useradd
  fi
fi

useradd --shell /bin/false "${TUNNEL_USER}"

AUTHORIZED_KEYS="/home/${TUNNEL_USER}/.ssh/authorized_keys"
touch "${AUTHORIZED_KEYS}"
chown root:root "${AUTHORIZED_KEYS}"
chmod 600 "${AUTHORIZED_KEYS}"
