#!/usr/bin/env sh
set -eu

if [ "$#" -gt 1 ]; then
  echo "Too many arguments."
  exit 1
elif [ "$#" = 1 ]; then
  case "$1" in
    --pre)
      # Free port 22 for OpenSSH
      uci set dropbear.@dropbear[0].Port=2222
      uci commit dropbear
      /etc/init.d/dropbear restart
      exit 0
      ;;
    --post)
      # Disable Dropbear
      /etc/init.d/dropbear stop
      /etc/init.d/dropbear disable
      uci set dropbear.@dropbear[0].Port=22
      uci commit dropbear
      exit 0
      ;;
    --*)
      echo "Unknown argument."
      exit 1
      ;;
  esac
fi

# Install OpenSSH
if command -v opkg > /dev/null; then
  opkg update
  if opkg list-installed | grep "openssh-server"; then
    NEW_INSTALL=false
  else
    NEW_INSTALL=true
  fi
  opkg install dropbearconvert openssh-server openssh-sftp-server
else
  apk update
  if apk list -i | grep "openssh-server"; then
    NEW_INSTALL=false
  else
    NEW_INSTALL=true
  fi
  apk add dropbearconvert openssh-server openssh-sftp-server
fi

if [ "${NEW_INSTALL}" = true ]; then
  KEY="/etc/ssh/ssh_host_ed25519_key"
  rm -f "${KEY}" "${KEY}.pub"
  dropbearconvert dropbear openssh /etc/dropbear/dropbear_ed25519_host_key "${KEY}"
  chmod 600 "${KEY}"
  ssh-keygen -y -f "${KEY}" > "${KEY}.pub"

  # The dropbearconvert package is no longer needed, so this frees up some disk space.
  # if command -v opkg > /dev/null; then
  #   opkg remove dropbearconvert
  # else
  #   apk del dropbearconvert
fi

/etc/init.d/sshd restart
