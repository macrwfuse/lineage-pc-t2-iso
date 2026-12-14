# Build guide

## Prerequisites

Repository secrets:

```text
SB_PRIVATE_KEY   PEM-encoded Secure Boot/MOK private key
SB_CERT          PEM-encoded certificate matching the key
```

If either secret is unset the kernel workflow generates a one-run key. That key is published as `pc-secureboot.der` and must be enrolled on the target machine.

## Step 1: build the kernel

Run `.github/workflows/build-t2-kernel.yml` with `workflow_dispatch`.

The workflow:

1. downloads pinned Linux 6.18.65;
2. clones pinned LineageOS PC build inputs;
3. applies vendored T2Linux patches from `patches/t2`;
4. merges `configs/base-6.18.config` and `configs/t2.fragment`;
5. verifies config;
6. builds and signs the kernel and modules;
7. uploads artifact `t2-remaster-kernel`.

## Step 2: remaster the ISO

Run `.github/workflows/build-t2-iso.yml` with:

- `kernel_run_id`: successful run ID from step 1;
- `variant`: `microg` or `gapps`;
- `publish`: `false` for validation, `true` to create a release.

The workflow downloads the artifact, verifies it, downloads and verifies the pinned official ISO, rebuilds EROFS `system.img`, replaces the kernel, validates the output, splits it into 900 MiB parts and optionally publishes a release.

## Updating patches

Do not point CI at a moving branch. Update `patches/t2/UPSTREAM.json`, the vendored patch files and `patches/t2/SHA256SUMS` together in one reviewed commit.
