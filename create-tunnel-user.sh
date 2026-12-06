#!/usr/bin/env sh
set -eu

TUNNEL_USER="ssh-tunnel"

if grep "^${TUNNEL_USER}:" /etc/passwd; then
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

SSH_CONFIG_DIR="/home/${TUNNEL_USER}/.ssh"
AUTHORIZED_KEYS="${SSH_CONFIG_DIR}/authorized_keys"
mkdir -p "${SSH_CONFIG_DIR}"
touch "${AUTHORIZED_KEYS}"
chown root:root "${AUTHORIZED_KEYS}"
chmod 644 "${AUTHORIZED_KEYS}"

/etc/init.d/sshd restart
