# Apple T2 LineageOS-for-PCs ISO (experimental)

Base ISO: `BASE_ISO` (SHA-256 `BASE_ISO_SHA256`)  
Remastered ISO SHA-256: `REMASTERED_ISO_SHA256`  
Kernel: Linux `KERNEL_VERSION` + T2Linux patches (`PATCH_COMMIT`)  
Kernel release: `KERNEL_RELEASE`

This is a kernel/module-only remaster of an official LineageOS for PCs ISO. It is not a full Android rebuild and is not a LineageOS official build.

Target machines are Intel T2 MacBook Pro 2019/2020 models, initially MacBookPro16,1/16,2/16,3. Other Intel T2 Macs are unverified. Apple Silicon is out of scope.

Limits:

- Touch ID and Secure Enclave are not supported.
- Restricted Apple/Broadcom firmware is not bundled.
- Wi-Fi, Bluetooth, audio, camera, Touch Bar and suspend/resume are hardware-validation dependent.
- Do not apply normal OTA updates on top of the remastered image.

With Secure Boot enabled, enroll the kernel key `ENROLL_THIS_KEY_TOO_kernel.der` and the upstream GRUB key `ENROLL_THIS_KEY_IN_MOKMANAGER.der`.

Reassemble the split ISO:

```bash
# download every part listed in SHA256SUMS.parts
cat BASE_ISO.part.* > BASE_ISO
sha256sum -c SHA256SUMS.iso
```
