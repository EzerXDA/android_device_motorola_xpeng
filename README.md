# Motorola Moto G200 5G / Edge S30 (XPENG)

Standalone LineageOS 24 device tree adapted from the PixelOS Tundra layout.
Hardware configuration is for XPENG and uses Davi's XPENG 6.6 prebuilt.

Build projects:

| Project | Branch | Checkout |
| --- | --- | --- |
| EzerXDA/android_device_motorola_xpeng | LINEAGE-24.0-6.6-TUNDRA-BASE | device/motorola/xpeng |
| EzerXDA/android_vendor_motorola_xpeng | LINEAGE-24.0-6.6-TUNDRA-BASE | vendor/motorola/xpeng |
| EzerXDA/android_device_motorola_xpeng-kernel | lineage-24-6.6 | device/motorola/xpeng-kernel |
| LineageOS/android_hardware_motorola | lineage-24.0 | hardware/motorola |

Boot and vendor_boot use header v3 and LZ4 ramdisks. ODM and vendor_dlkm
are independent logical partitions. Images are built with EROFS and the
first-stage fstab also accepts ext4. Use the boot images and logical
partitions from the same build.
