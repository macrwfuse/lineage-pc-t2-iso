# Firmware policy

This repository and its releases do not include restricted firmware blobs.

Not bundled:

- Apple T2 camera/AVE firmware;
- Broadcom BCM4377/BCM4378/BCM4387 Wi-Fi/Bluetooth firmware;
- FaceTimeHD firmware extracted from macOS;
- any NVRAM files that cannot be legally redistributed.

Where firmware is available through `linux-firmware` under redistribution-compatible terms, the ISO's existing firmware tree or user-supplied firmware directory should be used. The remaster itself only changes the kernel and modules; it does not add or modify firmware files.

`CONFIG_T2BCE_AVE` is disabled to avoid an unusable camera stack in early validation builds.

Before claiming camera, Wi-Fi or Bluetooth support on a model, validate the exact firmware path and licensing for that machine.
