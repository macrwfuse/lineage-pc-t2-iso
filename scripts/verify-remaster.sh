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
fsck.erofs --extract="$erofsroot" --xattrs --path=/ "$WORK/iso/lineage/system.img"
moddir=
for candidate in "$erofsroot/system/vendor/lib/modules" "$erofsroot/vendor/lib/modules"; do
  if [[ -d $candidate ]]; then
    moddir=$candidate
    break
  fi
done
test -n "$moddir" || { echo "no modules directory in system.img" >&2; exit 1; }
test -f "$moddir/modules.dep"
test -f "$moddir/modules.alias"
for module in t2bce_core.ko t2bce_dma.ko t2bce_vhci.ko t2bce_audio.ko hid-apple.ko hid-magicmouse.ko brcmfmac.ko hci_bcm4377.ko; do
  found=$(find "$moddir" -type f -name "$module" -print -quit)
  [[ -n $found ]] || { echo "missing module: $module" >&2; exit 1; }
done
if [[ -n $EXPECTED ]]; then
  grep -aqF -- "$EXPECTED" "$WORK/iso/lineage/kernel" || { echo "kernel does not contain release $EXPECTED" >&2; exit 1; }
fi
echo "remaster verified: $ISO"
