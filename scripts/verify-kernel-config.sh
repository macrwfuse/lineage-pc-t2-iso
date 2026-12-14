#!/usr/bin/env bash
set -euo pipefail
CONFIG=${1:?usage: verify-kernel-config.sh /path/to/.config}
require() {
  local symbol=$1 value=$2 line
  line=$(grep -F -m1 "$symbol=" "$CONFIG" || true)
  [[ $line == "$symbol=$value" ]] || { echo "bad config: expected $symbol=$value, got ${line:-<missing>}" >&2; exit 1; }
}
unset_symbol() {
  local symbol=$1
  if grep -Eq "^${symbol}=[^\" ]" "$CONFIG"; then
    echo "bad config: $symbol must not be enabled" >&2
    exit 1
  fi
}
require CONFIG_STAGING y
require CONFIG_T2BCE_DMA m
require CONFIG_T2BCE_CORE m
require CONFIG_T2BCE_VHCI m
require CONFIG_T2BCE_AUDIO m
unset_symbol CONFIG_T2BCE_AVE
require CONFIG_HID_APPLE m
require CONFIG_HID_MAGICMOUSE m
require CONFIG_HID_APPLETB_BL y
require CONFIG_HID_APPLETB_KBD y
require CONFIG_DRM_APPLETBDRM m
require CONFIG_INPUT_UINPUT y
require CONFIG_BRCMFMAC m
require CONFIG_BT_HCIBCM4377 m
require CONFIG_IKCONFIG y
require CONFIG_IKCONFIG_PROC y
require CONFIG_EROFS_FS y
require CONFIG_EXT4_FS y
require CONFIG_OVERLAY_FS y
require CONFIG_SQUASHFS y
require CONFIG_DM_VERITY y
require CONFIG_CRYPTO y
require CONFIG_PCI y
require CONFIG_USB y
require CONFIG_SCSI y
require CONFIG_BLK_DEV_SD y
require CONFIG_MODULES y
if grep -Eq '^CONFIG_MODULE_COMPRESS(_[A-Z0-9]+)?=y$' "$CONFIG"; then
  echo "bad config: module compression is enabled; remaster installs plain *.ko" >&2
  exit 1
fi
echo "kernel config OK: $CONFIG"
