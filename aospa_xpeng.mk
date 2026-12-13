#
# SPDX-FileCopyrightText: Paranoid Android
# SPDX-License-Identifier: Apache-2.0
#

# Only build this product when it is the target product.
ifeq (aospa_xpeng,$(TARGET_PRODUCT))

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base_telephony.mk)

# Inherit from the device configuration.
$(call inherit-product, device/motorola/xpeng/device.mk)

# Inherit from the AOSPA configuration.
$(call inherit-product, vendor/aospa/target/product/aospa-target.mk)

TARGET_SUPPORTS_OMX_SERVICE := false

# Device identifiers
PRODUCT_BRAND := motorola
PRODUCT_DEVICE := xpeng
PRODUCT_MANUFACTURER := motorola
PRODUCT_MODEL := moto g200 5G
PRODUCT_NAME := aospa_xpeng

# ART userfaultfd GC (Linux 6.6 supports userfaultfd + MREMAP_DONTUNMAP)
PRODUCT_ENABLE_UFFD_GC := true

# Prebuilt 6.6 kernel: skip build-time VINTF kernel config matrix enforcement
PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := false

PRODUCT_GMS_CLIENTID_BASE := android-motorola

# Boot animation resolution
TARGET_BOOT_ANIMATION_RES := 1080

# Build fingerprint from stock firmware (S1RXS32.50-13-25)
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="xpeng_g-user 12 S1RXS32.50-13-25 5fb68-c44485 release-keys" \
    BuildFingerprint=motorola/xpeng_g/xpeng:12/S1RXS32.50-13-25/5fb68-c44485:user/release-keys \
    DeviceProduct=xpeng_retail

endif
