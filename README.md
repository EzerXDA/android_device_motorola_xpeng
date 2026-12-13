# Motorola moto g200 5G / edge S30 (`xpeng`) — AOSPA / PenguinOS (Linux 6.6)

Standalone AOSPA (`calcite`, Android 17) / PenguinOS device tree for `xpeng` (Snapdragon 888+ / `lahaina`) running prebuilt **Linux 6.6** with separate `odm` and `vendor_dlkm` EROFS partitions, SELinux Enforcing, Vulkan 1.3, USB-C audio fix, recovery battery fix, and GKI 6.6 UFS BSG bootctrl fix.

## Repositories (`6.6-aospa`)

```bash
# Device Tree
git clone -b 6.6-aospa https://github.com/EzerXDA/android_device_motorola_xpeng device/motorola/xpeng

# Prebuilt Linux 6.6 Kernel + UAPI Headers (qti_kernel_headers + audio_kernel_headers)
git clone -b 6.6-aospa --depth=1 https://github.com/EzerXDA/android_device_motorola_xpeng-kernel device/motorola/xpeng-kernel

# Standalone Vendor Blobs (AOSPA namespaces + libgui)
git clone -b 6.6-aospa --depth=1 https://github.com/EzerXDA/android_vendor_motorola_xpeng vendor/motorola/xpeng

# Motorola Hardware (AOSPA / PenguinOS compatible)
git clone -b penguin https://github.com/Shivamingale3/android_hardware_motorola hardware/motorola

# QTI BootControl HAL (GKI 6.6 UFS BSG /dev/ufs-bsg0 fix — prevents recovery sideload Error 5)
rm -rf hardware/qcom/bootctrl
git clone -b 6.6-aospa https://github.com/EzerXDA/android_hardware_qcom-caf_bootctrl hardware/qcom/bootctrl

# Optional: Moto Camera 4
git clone -b lineage-24.0-6.6 --depth=1 https://github.com/EzerXDA/android_vendor_motorola_MotCamera4-xpeng vendor/motorola/MotCamera4
```

## Platform HALs (`lahaina`)

Make sure your AOSPA / PenguinOS tree has the `lahaina` platform HALs synced (from `vendor/aospa/products/platforms/lahaina.xml`):
- `vendor/qcom/opensource/audio-hal/primary-hal` (`calcite-888`)
- `hardware/qcom/display` (`calcite-888`)
- `hardware/qcom/gps` (`calcite-legacy-component`)
- `hardware/qcom/media` (`calcite-888`)
- `vendor/qcom/opensource/thermal-hal` (`calcite-legacy`)

A ready-to-use `beans.xml` template is included in `aospa/beans.xml` (can be copied to `vendor/aospa/products/xpeng/beans.xml` alongside `aospa_xpeng.mk` if building with AOSPA's `rom-build.sh`).

## Building

```bash
source build/envsetup.sh
lunch aospa_xpeng-userdebug   # or aospa_xpeng-user / ./rom-build.sh xpeng
mka bacon                     # or mka otapackage
```

## Credits

- **Davi** — Linux 6.6 kernel base for `xpeng`
- **Jotanh** — Prebuilt kernel integration script
- **EzerMod (EzerXDA)** — `xpeng` 6.6 device tree, AOSPA port, recovery battery & bootctrl fixes
- **Paranoid Android (AOSPA) & LineageOS** — Platform base and HALs
