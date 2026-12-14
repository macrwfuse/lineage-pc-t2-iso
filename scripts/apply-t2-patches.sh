#!/usr/bin/env bash
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
PATCH_DIR=${PATCH_DIR:-$HERE/../patches/t2}
KERNEL_SRC=${KERNEL_SRC:?KERNEL_SRC must be set}
cd "$PATCH_DIR"
sha256sum -c SHA256SUMS
mapfile -t patches < <(find . -maxdepth 1 -type f -name '[0-9][0-9][0-9][0-9]-*.patch' -printf '%f\n' | sort)
((${#patches[@]})) || { echo "no T2 patches in $PATCH_DIR" >&2; exit 1; }
for patch in "${patches[@]}"; do
  echo "-- applying $patch"
  git -C "$KERNEL_SRC" apply --whitespace=nowarn "$PATCH_DIR/$patch"
done
