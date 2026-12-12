# Motorola Moto G200 5G / Edge S30 (`xpeng`) — Linux 6.6 Device Tree

Standalone plug-and-play device tree for **Motorola Moto G200 5G / Edge S30 (`xpeng`)** targeting **Android 17 / LineageOS 24.0** with **Linux Kernel 6.6**, **SELinux Enforcing**, separate `odm` / `vendor_dlkm` EROFS partitions, working recovery battery & UFS BSG A/B slot switching (no manual CAF patches required).

---

## Repositories

| Path | Repository | Branch |
|---|---|---|
| `device/motorola/xpeng` | `EzerXDA/android_device_motorola_xpeng` | `lineage-24.0-6.6` |
| `vendor/motorola/xpeng` | `EzerXDA/android_vendor_motorola_xpeng` | `lineage-24.0-6.6` |
| `device/motorola/xpeng-kernel` | `EzerXDA/android_device_motorola_xpeng-kernel` | `lineage-24-6.6` |
| `hardware/qcom-caf/common` | `EzerXDA/android_hardware_qcom-caf_common` | `lineage-24.0-6.6` |
| `hardware/qcom-caf/bootctrl` | `EzerXDA/android_hardware_qcom-caf_bootctrl` | `lineage-24.0-6.6` |
| `vendor/motorola/MotCamera4` *(optional, Git LFS)* | `EzerXDA/android_vendor_motorola_MotCamera4-xpeng` | `lineage-24.0-6.6` |

---

## Quick Clone (Plug-and-Play)

Run from the root of your ROM source tree:

```bash
# Required if cloning Moto Camera 4 (uses Git LFS)
git lfs install

# Device, Vendor & Prebuilt Kernel 6.6
rm -rf device/motorola/xpeng vendor/motorola/xpeng device/motorola/xpeng-kernel
git clone --depth=1 -b lineage-24.0-6.6 https://github.com/EzerXDA/android_device_motorola_xpeng.git device/motorola/xpeng
git clone --depth=1 -b lineage-24.0-6.6 https://github.com/EzerXDA/android_vendor_motorola_xpeng.git vendor/motorola/xpeng
git clone --depth=1 -b lineage-24-6.6 https://github.com/EzerXDA/android_device_motorola_xpeng-kernel.git device/motorola/xpeng-kernel

# CAF forks for Linux 6.6 (prebuilt kernel headers + GKI 6.6 UFS BSG bootctrl)
rm -rf hardware/qcom-caf/common hardware/qcom-caf/bootctrl
git clone --depth=1 -b lineage-24.0-6.6 https://github.com/EzerXDA/android_hardware_qcom-caf_common.git hardware/qcom-caf/common
git clone --depth=1 -b lineage-24.0-6.6 https://github.com/EzerXDA/android_hardware_qcom-caf_bootctrl.git hardware/qcom-caf/bootctrl

# Optional: Moto Camera 4 (auto-inherited by device.mk if present)
rm -rf vendor/motorola/MotCamera4
git clone --depth=1 -b lineage-24.0-6.6 https://github.com/EzerXDA/android_vendor_motorola_MotCamera4-xpeng.git vendor/motorola/MotCamera4
```

---

## Credits

- **Davi** — Linux 6.6 kernel base
- **Jotanh** — Prebuilt script
- **EzerMod** — Device tree bringup, fixes & maintenance
- **LineageOS** — Base device tree & Android/CAF infrastructure
