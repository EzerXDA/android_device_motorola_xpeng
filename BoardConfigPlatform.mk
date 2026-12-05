#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

include device/motorola/sm7325-common/BoardConfigCommon.mk

# XPENG 6.6 gzip ramdisks fit the boot image budgets.
BOARD_KERNEL_CMDLINE += ignore_loglevel printk.always_kmsg_dump=1 pstore.backend=ramoops
BOARD_RAMDISK_USE_LZ4 := false
BOARD_BOOTIMAGE_PARTITION_SIZE := 56623104
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 4194304

BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := erofs

# Keep XPENG-specific configuration in the product tree.
TARGET_FS_CONFIG_GEN := $(DEVICE_PATH)/config.fs
TARGET_ODM_PROP := $(filter-out $(COMMON_PATH)/odm.prop,$(TARGET_ODM_PROP)) $(DEVICE_PATH)/odm.prop
TARGET_PRODUCT_PROP := $(filter-out $(COMMON_PATH)/product.prop,$(TARGET_PRODUCT_PROP)) $(DEVICE_PATH)/product-platform.prop
TARGET_SYSTEM_EXT_PROP := $(filter-out $(COMMON_PATH)/system_ext.prop,$(TARGET_SYSTEM_EXT_PROP)) $(DEVICE_PATH)/system_ext-platform.prop
TARGET_VENDOR_PROP := $(filter-out $(COMMON_PATH)/vendor.prop,$(TARGET_VENDOR_PROP)) $(DEVICE_PATH)/vendor-platform.prop
BOARD_VENDOR_SEPOLICY_DIRS := $(filter-out $(COMMON_PATH)/sepolicy/vendor,$(BOARD_VENDOR_SEPOLICY_DIRS)) $(DEVICE_PATH)/sepolicy/vendor
