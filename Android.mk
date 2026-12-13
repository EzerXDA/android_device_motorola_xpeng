#
# SPDX-FileCopyrightText: Paranoid Android
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),xpeng)

# Stage prebuilt Linux 6.6 kernel UAPI headers into $(TARGET_OUT_INTERMEDIATES)/KERNEL_OBJ/usr
# for legacy Make HALs (e.g. QTI calcite-888 audio HAL) that depend on KERNEL_OBJ/usr when
# TARGET_PREBUILT_KERNEL skips device/qcom/kernelscripts/kernel_definitions.mk.
ifneq ($(TARGET_PREBUILT_KERNEL),)
XPENG_KERNEL_DIST ?= device/motorola/xpeng-kernel
XPENG_KERNEL_OBJ_USR := $(TARGET_OUT_INTERMEDIATES)/KERNEL_OBJ/usr
$(XPENG_KERNEL_OBJ_USR): $(XPENG_KERNEL_DIST)/kernel-headers.tar.gz \
                         $(XPENG_KERNEL_DIST)/qti-uapi/kernel-headers/sound/compress_params.h
	@echo "Staging prebuilt Linux 6.6 kernel headers to $@"
	@rm -rf $@
	@mkdir -p $@/include $@/include/audio $@/techpack/audio/include
	@cp -rf $(XPENG_KERNEL_DIST)/qti-uapi/kernel-headers/* $@/include/
	@cp -rf $(XPENG_KERNEL_DIST)/display-uapi/kernel-headers/* $@/include/
	@cp -rf $(XPENG_KERNEL_DIST)/sm6475-module-uapi/audio-headers/* $@/include/
	@cp -rf $(XPENG_KERNEL_DIST)/sm6475-module-uapi/audio-headers/audio/* $@/include/audio/
	@cp -rf $(XPENG_KERNEL_DIST)/sm6475-module-uapi/audio-headers/audio/* $@/techpack/audio/include/
	@touch $@
endif

endif
