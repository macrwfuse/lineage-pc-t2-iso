#!/usr/bin/env bash
set -euo pipefail
MODDIR=${1:?usage: generate-modules-load.sh /path/to/modules-install/lib/modules/<release>}
out=$MODDIR/modules.load.t2
{
  for module in t2bce_dma t2bce_core t2bce_vhci t2bce_audio; do
    find "$MODDIR" -type f -name "$module.ko" -printf '%f\n' -quit
  done
  for module in hid_apple hid_magicmouse appletb_kbd appletb_bl appletbdrm brcmfmac hci_bcm4377; do
    find "$MODDIR" -type f -name "$module.ko" -printf '%f\n' -quit
  done
} | sed '/^$/d' | awk '!seen[$0]++' > "$out"
mv "$out" "$MODDIR/modules.load"
cat "$MODDIR/modules.load"
