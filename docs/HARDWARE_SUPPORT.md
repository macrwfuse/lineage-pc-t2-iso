# Hardware support

## Target

This project targets Intel MacBook Pro 2019/2020 machines with Apple T2:

- MacBookPro16,1
- MacBookPro16,2
- MacBookPro16,3

Apple Silicon Macs are not supported.

## Kernel-level enablement

The kernel build includes T2Linux patches and config for:

- Apple T2 bridge driver stack (`t2bce` DMA/core/VHCI/audio);
- T2 trackpad handling (`hid_apple`, `hid_magicmouse`);
- in-tree Touch Bar support (`HID_APPLETB_*`, `DRM_APPLETBDRM`);
- Broadcom Wi-Fi and Bluetooth (`brcmfmac`, `hci_bcm4377`).

`CONFIG_T2BCE_AVE` is disabled. Camera path is out of scope for the first validation builds.

## Not supported

- Touch ID.
- Secure Enclave as TPM/KeyMint.
- Apple FileVault integration.
- Bundled proprietary firmware.

## Validation checklist

After booting the remastered ISO:

```bash
uname -r
lsmod | egrep 't2bce|brcmfmac|hid_apple|magicmouse|appletb|uinput'
dmesg | egrep -i 't2|brcmfmac|apple|brcm|firmware'
```

Test manually:

- internal keyboard;
- trackpad;
- Touch Bar display and function row;
- audio playback;
- Wi-Fi;
- Bluetooth;
- suspend/resume;
- Secure Boot with enrolled MOK keys.

Report results with machine model, release tag and relevant `dmesg` output.
