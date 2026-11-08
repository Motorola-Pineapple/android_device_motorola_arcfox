#
# Copyright (C) 2025 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# AAPT
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := 400dpi
PRODUCT_AAPT_PREBUILT_DPI := xxxhdpi xxhdpi xhdpi hdpi

# Boot animation
$(call soong_config_set_bool,bootanimation,multidisplay,true)
TARGET_SCREEN_HEIGHT := 2640
TARGET_SCREEN_WIDTH := 1080

# Screen
TARGET_SCREEN_DENSITY := 420

# Display
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/config/displayconfig/display_id_4630947043778501763.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_id_4630947043778501763.xml \
    $(LOCAL_PATH)/config/displayconfig/display_id_4630947043778501764.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_id_4630947043778501764.xml \
    $(LOCAL_PATH)/config/displayconfig/display_layout_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_layout_configuration.xml

# Audio
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/config/audio/audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_cliffs/audio_policy_configuration.xml \
    $(LOCAL_PATH)/config/audio/bluetooth_qti_audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/bluetooth_qti_audio_policy_configuration.xml \
    $(LOCAL_PATH)/config/audio/mixer_paths_cliffs_mtp.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_cliffs/mixer_paths_cliffs_mtp.xml \
    $(LOCAL_PATH)/config/audio/resourcemanager_cliffs_mtp.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_cliffs/resourcemanager_cliffs_mtp.xml \
    $(LOCAL_PATH)/config/audio/audio_ext_spkr.conf:$(TARGET_COPY_OUT_VENDOR)/etc/audio_ext_spkr.conf \
    $(LOCAL_PATH)/config/audio/usecaseKvManager.xml:$(TARGET_COPY_OUT_VENDOR)/etc/usecaseKvManager.xml

# Sensors
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.sensor.hinge_angle.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.hinge_angle.xml

# VINTF
ODM_MANIFEST_SKUS += dne dnej dnep ne nep
ODM_MANIFEST_DNE_FILES := $(LOCAL_PATH)/configs/vintf/sku/manifest_dne.xml
ODM_MANIFEST_DNEJ_FILES := $(LOCAL_PATH)/configs/vintf/sku/manifest_dnej.xml
ODM_MANIFEST_DNEP_FILES := $(LOCAL_PATH)/configs/vintf/sku/manifest_dnep.xml
ODM_MANIFEST_NEP_FILES := $(LOCAL_PATH)/configs/vintf/sku/manifest_nep.xml
ODM_MANIFEST_NE_FILES := $(LOCAL_PATH)/configs/vintf/sku/manifest_ne.xml


# Init
PRODUCT_PACKAGES += \
    init.mmi.overlay.rc

# Overlay
PRODUCT_PACKAGES += \
    FrameworksResDevice \
    LineageSystemUIResDevice \
    SettingsResDevice \
    SystemUIResDevice

# Sensors
$(call soong_config_set_bool,moto_sensors,single_tap,true)
$(call soong_config_set_bool,moto_sensors,secondary_touchscreen,true)

# Shipping API Level
BOARD_SHIPPING_API_LEVEL := 202404
PRODUCT_SHIPPING_API_LEVEL := 35

# Touch
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/config/idc/fts_ts.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/fts_ts.idc \
    $(LOCAL_PATH)/config/idc/gdx_cli_0.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/gdx_cli_0.idc

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += $(LOCAL_PATH)

# Inherit from motorola sm8650-common
$(call inherit-product, device/motorola/sm8650-common/common.mk)

# Inherit from vendor blobs
$(call inherit-product, vendor/motorola/arcfox/arcfox-vendor.mk)
