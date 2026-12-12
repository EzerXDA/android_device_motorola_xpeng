# Motorola moto g200 5G / edge S30 (`xpeng`) — YAAP `seventeen` (Linux 6.6)

Standalone YAAP (`seventeen`, Android 17) device tree for `xpeng` (Snapdragon 888+ / `lahaina`) running prebuilt **Linux 6.6** with separate `odm` and `vendor_dlkm` EROFS partitions, SELinux Enforcing, Vulkan 1.3, USB-C audio fix, ST21NFC YAAP service-override fix, recovery battery fix, and GKI 6.6 UFS BSG bootctrl fix.

## Repositories (`6.6-yaap`)

```bash
# Device Tree (YAAP seventeen + ST21NFC fix)
git clone -b 6.6-yaap https://github.com/EzerXDA/android_device_motorola_xpeng device/motorola/xpeng

# Prebuilt Linux 6.6 Kernel
git clone -b lineage-24-6.6 --depth=1 https://github.com/EzerXDA/android_device_motorola_xpeng-kernel device/motorola/xpeng-kernel

# Standalone Vendor Blobs
git clone -b lineage-24.0-6.6 --depth=1 https://github.com/EzerXDA/android_vendor_motorola_xpeng vendor/motorola/xpeng

# Moto Camera 4 (optional)
git clone -b lineage-24.0-6.6 --depth=1 https://github.com/EzerXDA/android_vendor_motorola_MotCamera4-xpeng vendor/motorola/MotCamera4

# Hardware Motorola + devicesettings (required by MotoActions on YAAP)
git clone -b lineage-24.0 https://github.com/LineageOS/android_hardware_motorola hardware/motorola
git clone -b lineage-24.0 https://github.com/LineageOS/android_packages_resources_devicesettings packages/resources/devicesettings

# QCOM Common + BootCtrl 6.6 (audio UAPI + GKI 6.6 UFS BSG Error 5 fix)
rm -rf hardware/qcom-caf/common hardware/qcom-caf/bootctrl
git clone -b lineage-24.0-6.6 https://github.com/EzerXDA/android_hardware_qcom-caf_common hardware/qcom-caf/common
git clone -b lineage-24.0-6.6 https://github.com/EzerXDA/android_hardware_qcom-caf_bootctrl hardware/qcom-caf/bootctrl
```

## Signing (`release-keys`)

YAAP automatically signs builds when keys exist in `vendor/yaap/signing/keys/` (`releasekey.pk8` + `.x509.pem`, etc.).

## Building

```bash
source build/envsetup.sh
lunch yaap_xpeng-user      # GAPPS enabled by default (set TARGET_BUILD_GAPPS=false for MicroG/Vanilla)
m yaap
```

## Credits

- **Davi** — Linux 6.6 kernel base for `xpeng`
- **Jotanh** — Prebuilt kernel integration script
- **EzerMod (EzerXDA)** — `xpeng` 6.6 device tree, YAAP bring-up, ST21NFC/recovery/bootctrl fixes
- **YAAP & LineageOS** — Platform base and HALs
