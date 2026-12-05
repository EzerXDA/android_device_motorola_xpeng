#
# SPDX-License-Identifier: Apache-2.0
#

# Built artifacts from the same xpeng 6.6 kernel revision and configuration.
XPENG_KERNEL_DIST ?= device/motorola/xpeng-kernel
xpeng_kernel_files := Image dtbs/xpeng.dtb dtbs/dtbo.img kernel-headers/linux/version.h display-uapi/kernel-headers/display/drm/msm_drm_pp.h display-uapi/kernel-headers/display/drm/sde_drm.h vendor_dlkm/modules.load vendor_ramdisk/modules.load vendor_ramdisk/modules.load.recovery
xpeng_kernel_missing := $(foreach f,$(xpeng_kernel_files),$(if $(wildcard $(XPENG_KERNEL_DIST)/$(f)),,$(f)))
ifneq ($(strip $(xpeng_kernel_missing)),)
$(error xpeng 6.6 dist is incomplete. Missing $(xpeng_kernel_missing))
endif

TARGET_KERNEL_VERSION := 6.6
TARGET_KERNEL_SOURCE :=
TARGET_KERNEL_CONFIG :=
TARGET_FORCE_PREBUILT_KERNEL := true
TARGET_PREBUILT_KERNEL := $(XPENG_KERNEL_DIST)/Image
TARGET_PREBUILT_KERNEL_HEADERS := $(XPENG_KERNEL_DIST)/kernel-headers
TARGET_BOARD_KERNEL_HEADERS += $(XPENG_KERNEL_DIST)/display-uapi/kernel-headers
BOARD_PREBUILT_DTBIMAGE_DIR := $(XPENG_KERNEL_DIST)/dtbs
BOARD_PREBUILT_DTBOIMAGE := $(XPENG_KERNEL_DIST)/dtbs/dtbo.img

BOARD_VENDOR_KERNEL_MODULES := $(wildcard $(XPENG_KERNEL_DIST)/vendor_dlkm/*.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(strip $(shell cat $(XPENG_KERNEL_DIST)/vendor_dlkm/modules.load))
BOARD_VENDOR_RAMDISK_KERNEL_MODULES := $(wildcard $(XPENG_KERNEL_DIST)/vendor_ramdisk/*.ko)
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(strip $(shell cat $(XPENG_KERNEL_DIST)/vendor_ramdisk/modules.load))
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(strip $(shell cat $(XPENG_KERNEL_DIST)/vendor_ramdisk/modules.load.recovery))

# Request the panel stack in first-stage init, as recovery already does.
xpeng_panel_modules := panel_event_notifier.ko dispcc-lahaina.ko qti-fixed-regulator.ko leds_aw99703.ko altmode-glink.ko msm_drm.ko
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD) $(filter-out $(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD),$(filter $(xpeng_panel_modules),$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD)))
BOARD_VENDOR_KERNEL_MODULES_BLOCKLIST_FILE := $(wildcard $(XPENG_KERNEL_DIST)/vendor_dlkm/modules.blocklist)
ifneq ($(strip $(filter-out $(notdir $(BOARD_VENDOR_KERNEL_MODULES)),$(BOARD_VENDOR_KERNEL_MODULES_LOAD))),)
$(error xpeng 6.6 vendor_dlkm module list contains files missing from dist)
endif
ifneq ($(strip $(filter-out $(notdir $(BOARD_VENDOR_RAMDISK_KERNEL_MODULES)),$(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD) $(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD))),)
$(error xpeng 6.6 ramdisk module list contains files missing from dist)
endif
ifeq ($(strip $(BOARD_VENDOR_KERNEL_MODULES_LOAD)),)
$(error xpeng 6.6 vendor_dlkm modules.load is empty)
endif
ifeq ($(strip $(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD)),)
$(error xpeng 6.6 ramdisk modules.load is empty)
endif

BOOT_KERNEL_MODULES := $(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD)
# Package the ODM contents inside the vendor filesystem for this test.
TARGET_COPY_OUT_ODM := vendor/odm
AB_OTA_PARTITIONS += vendor_dlkm
BOARD_MOT_DP_GROUP_PARTITION_LIST += vendor_dlkm
TARGET_COPY_OUT_VENDOR_DLKM := vendor_dlkm
BOARD_VENDOR_DLKMIMAGE_FILE_SYSTEM_TYPE := erofs
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/kernel/fstab.qcom
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/kernel/sepolicy
