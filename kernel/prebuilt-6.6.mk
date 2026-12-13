#
# SPDX-License-Identifier: Apache-2.0
#

# Prebuilt Linux 6.6 kernel artifacts (Image, dtbs, headers, vendor_dlkm, vendor_ramdisk).
XPENG_KERNEL_DIST ?= device/motorola/xpeng-kernel
xpeng_kernel_files := \
    Image \
    dtbs/xpeng.dtb \
    dtbs/dtbo.img \
    kernel-headers.tar.gz \
    kernel-headers/linux/version.h \
    display-uapi/kernel-headers/display/drm/msm_drm_pp.h \
    display-uapi/kernel-headers/display/drm/sde_drm.h \
    sm6475-module-uapi/audio-headers/audio/linux/msm_audio.h \
    vendor_dlkm/modules.load \
    vendor_dlkm/modules.softdep \
    vendor_ramdisk/modules.load \
    vendor_ramdisk/modules.load.recovery

xpeng_kernel_missing := $(foreach f,$(xpeng_kernel_files),$(if $(wildcard $(XPENG_KERNEL_DIST)/$(f)),,$(f)))
ifneq ($(strip $(xpeng_kernel_missing)),)
$(error xpeng 6.6 dist is incomplete. Missing $(xpeng_kernel_missing))
endif

# Note: Keep TARGET_KERNEL_VERSION at lahaina's 5.4 QTI userspace family during product
# config (device/qcom/common selects display/5.4, media/5.4, thermal netlink=false, etc.
# matching lahaina blobs). TARGET_PREBUILT_KERNEL disables AOSPA inline kernel builds.
TARGET_USES_KERNEL_PLATFORM := false
TARGET_KERNEL_SOURCE :=
TARGET_KERNEL_CONFIG :=
TARGET_FORCE_PREBUILT_KERNEL := true
TARGET_PREBUILT_KERNEL := $(XPENG_KERNEL_DIST)/Image
TARGET_PREBUILT_KERNEL_HEADERS := $(XPENG_KERNEL_DIST)/kernel-headers.tar.gz
TARGET_HAS_GENERIC_KERNEL_HEADERS := true
TARGET_BOARD_KERNEL_HEADERS := \
    $(XPENG_KERNEL_DIST)/qti-uapi/kernel-headers \
    $(XPENG_KERNEL_DIST)/display-uapi/kernel-headers
BOARD_PREBUILT_DTBIMAGE_DIR := $(XPENG_KERNEL_DIST)/dtbs
BOARD_PREBUILT_DTBOIMAGE := $(XPENG_KERNEL_DIST)/dtbs/dtbo.img

# Kernel modules (vendor_dlkm + vendor_ramdisk)
BOARD_VENDOR_KERNEL_MODULES := $(wildcard $(XPENG_KERNEL_DIST)/vendor_dlkm/*.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(strip $(shell cat $(XPENG_KERNEL_DIST)/vendor_dlkm/modules.load))
BOARD_VENDOR_KERNEL_MODULES_BLOCKLIST_FILE := $(wildcard $(XPENG_KERNEL_DIST)/vendor_dlkm/modules.blocklist)

# Recovery battery/ADSP modules (loaded only in recovery via modules.load.recovery)
XPENG_RECOVERY_ADSP_MODULES := \
    qrtr.ko \
    qrtr-smd.ko \
    smp2p.ko \
    qcom_pil_info.ko \
    qcom_ramdump.ko \
    qcom_sysmon.ko \
    qcom_q6v5.ko \
    mdt_loader.ko \
    qcom_q6v5_pas.ko \
    xpeng_rproc_boot.ko \
    bm_adsp_ulog.ko \
    mmi_charger.ko \
    qti_glink_charger.ko \
    qti_battery_charger.ko

BOARD_VENDOR_RAMDISK_KERNEL_MODULES := \
    $(wildcard $(XPENG_KERNEL_DIST)/vendor_ramdisk/*.ko) \
    $(addprefix $(XPENG_KERNEL_DIST)/vendor_dlkm/,$(XPENG_RECOVERY_ADSP_MODULES))
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(strip $(shell cat $(XPENG_KERNEL_DIST)/vendor_ramdisk/modules.load))
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := \
    $(strip $(shell cat $(XPENG_KERNEL_DIST)/vendor_ramdisk/modules.load.recovery)) \
    qti_pmic_glink.ko \
    $(XPENG_RECOVERY_ADSP_MODULES)
BOOT_KERNEL_MODULES := $(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD)

ifneq ($(strip $(filter-out $(notdir $(BOARD_VENDOR_KERNEL_MODULES)),$(BOARD_VENDOR_KERNEL_MODULES_LOAD))),)
$(error xpeng 6.6 vendor_dlkm module list contains files missing from dist)
endif
ifneq ($(strip $(filter-out $(notdir $(BOARD_VENDOR_RAMDISK_KERNEL_MODULES)),$(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD) $(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD))),)
$(error xpeng 6.6 ramdisk module list contains files missing from dist)
endif

# Separate ODM and VENDOR_DLKM logical partitions (EROFS)
AB_OTA_PARTITIONS += odm vendor_dlkm
BOARD_MOT_DP_GROUP_PARTITION_LIST += odm vendor_dlkm
TARGET_COPY_OUT_ODM := odm
BOARD_ODMIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_USES_VENDOR_DLKMIMAGE := true
TARGET_COPY_OUT_VENDOR_DLKM := vendor_dlkm
BOARD_VENDOR_DLKMIMAGE_FILE_SYSTEM_TYPE := erofs
