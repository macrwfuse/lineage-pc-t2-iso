# lineage-pc-t2-iso

Experimental LineageOS for PCs ISO remaster for Intel MacBook Pro 2019/2020 with Apple T2.

This project builds a signed Linux kernel with T2Linux patches and replaces only the kernel and modules inside a pinned official LineageOS for PCs ISO. It does not rebuild Android and does not modify Android HAL, init, sepolicy or firmware.

## Support

Target models:

- MacBookPro16,1
- MacBookPro16,2
- MacBookPro16,3

Other Intel T2 Macs may work but are unverified. Apple Silicon machines are out of scope.

Known limits:

- No Touch ID or Secure Enclave support.
- No restricted Apple/Broadcom firmware is bundled.
- Wi-Fi, Bluetooth, audio, camera, Touch Bar and suspend/resume require real hardware validation.
- This is an experimental remaster, not a LineageOS official build.

See `docs/HARDWARE_SUPPORT.md` and `docs/FIRMWARE.md`.

## Build

The project has two GitHub Actions workflows:

1. `build-t2-kernel` — builds, verifies and signs Linux 6.18.65 with vendored T2Linux patches.
2. `build-t2-iso` — downloads a kernel artifact, remasters a pinned official ISO, verifies and optionally publishes it.

Typical flow:

1. Run `build-t2-kernel`.
2. Copy the successful run ID.
3. Run `build-t2-iso` with that run ID and `publish=false` for validation.
4. If validation passes, run `build-t2-iso` again with `publish=true`.

Required repository secrets:

- `SB_PRIVATE_KEY`
- `SB_CERT`

If absent, the kernel workflow generates a one-run key. The resulting DER must be enrolled on the target machine and will not be reused.

## Remaster scope

The remaster script replaces:

- `/lineage/kernel`
- modules under `/system/vendor/lib/modules`
- the Secure Boot key note and kernel DER

Everything else comes from the pinned official ISO.

## Verification

Kernel workflow checks:

- vendored patch SHA256 sums;
- required T2 kernel config symbols;
- uncompressed modules;
- module index generation;
- kernel and module signing.

ISO workflow checks:

- artifact checksums and metadata;
- base ISO SHA256;
- EROFS extraction and rebuild;
- presence of required T2 modules and indexes;
- split-part reassembly checksum.
