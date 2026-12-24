# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0

PRODUCT_SOONG_NAMESPACES += vendor/xiaomi/dew

LOCAL_VENDOR_PATH := vendor/xiaomi/dew

PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,$(LOCAL_VENDOR_PATH)/proprietary/vendor,$(TARGET_COPY_OUT_VENDOR))

PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,$(LOCAL_VENDOR_PATH)/proprietary/vendor_dlkm,$(TARGET_COPY_OUT_VENDOR_DLKM))

PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,$(LOCAL_VENDOR_PATH)/proprietary/odm_dlkm,$(TARGET_COPY_OUT_ODM_DLKM))
