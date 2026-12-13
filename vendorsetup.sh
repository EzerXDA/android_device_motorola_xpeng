#!/usr/bin/env bash
#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

_xpeng_apply_patches() {
    local top="${ANDROID_BUILD_TOP:-$(pwd)}"
    local dt="$top/device/motorola/xpeng"
    local patch="$dt/patches/frameworks_base_fix_assist_key_cce.patch"
    local target="$top/frameworks/base"

    if [ ! -d "$target/.git" ] || [ ! -f "$patch" ]; then
        return 0
    fi

    if git -C "$target" apply --reverse --check "$patch" >/dev/null 2>&1; then
        return 0
    fi

    if git -C "$target" apply --check "$patch" >/dev/null 2>&1; then
        echo "xpeng: applying $(basename "$patch") to frameworks/base"
        git -C "$target" apply "$patch"
    fi
}

_xpeng_apply_patches
unset -f _xpeng_apply_patches
