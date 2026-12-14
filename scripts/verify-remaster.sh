#!/usr/bin/env bash
set -euo pipefail
ISO=${1:?usage: verify-remaster.sh /path/to/remastered.iso [expected-kernel-release]}
EXPECTED=${2:-}
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT
xorriso -osirrox on -indev "$ISO" -extract / "$WORK/iso" >/dev/null
test -f "$WORK/iso/lineage/kernel"
test -f "$WORK/iso/lineage/system.img"
erofsroot=$WORK/system-root
mkdir -p "$erofsroot"
fsck.erofs --extract="$erofsroot" --xattrs --path=/ "$WORK/iso/lineage/system.img" >/dev/null
moddir=$(find "$erofsroot" -type d -path '*/lib/modules/*' -printf '%p\n' | head -n1)
test -n "$moddir"
test -f "$moddir/modules.dep"
test -f "$moddir/modules.alias"
for module in t2bce_core.ko t2bce_dma.ko t2bce_vhci.ko t2bce_audio.ko hid_apple.ko hid_magicmouse.ko brcmfmac.ko hci_bcm4377.ko; do
  find "$moddir" -type f -name "$module" -print -quit | grep -q . || { echo "missing module: $module" >&2; exit 1; }
done
if [[ -n $EXPECTED ]]; then
  [[ $(basename "$moddir") == "$EXPECTED" ]] || { echo "module dir $(basename "$moddir") != $EXPECTED" >&2; exit 1; }
fi
echo "remaster verified: $ISO"
