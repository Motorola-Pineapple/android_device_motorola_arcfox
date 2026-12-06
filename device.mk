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

# Audio
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/audio/audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_cliffs/audio_policy_configuration.xml \
    $(LOCAL_PATH)/configs/audio/bluetooth_qti_audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/bluetooth_qti_audio_policy_configuration.xml \
    $(LOCAL_PATH)/configs/audio/mixer_paths_cliffs_mtp.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_cliffs/mixer_paths_cliffs_mtp.xml \
    $(LOCAL_PATH)/configs/audio/resourcemanager_cliffs_mtp.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_cliffs/resourcemanager_cliffs_mtp.xml \
    $(LOCAL_PATH)/configs/audio/audio_ext_spkr.conf:$(TARGET_COPY_OUT_VENDOR)/etc/audio_ext_spkr.conf \
    $(LOCAL_PATH)/configs/audio/usecaseKvManager.xml:$(TARGET_COPY_OUT_VENDOR)/etc/usecaseKvManager.xml

# Boot animation
TARGET_SCREEN_HEIGHT := 2640
TARGET_SCREEN_WIDTH := 1080
$(call soong_config_set_bool,bootanimation,multidisplay,true)


# Display
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/displayconfig/display_id_4630947043778501763.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_id_4630947043778501763.xml \
    $(LOCAL_PATH)/configs/displayconfig/display_id_4630947043778501764.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_id_4630947043778501764.xml \
    $(LOCAL_PATH)/configs/displayconfig/display_layout_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_layout_configuration.xml

# eUICC
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.telephony.euicc.mep.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/android.hardware.telephony.euicc.mep.xml

# Init
PRODUCT_PACKAGES += \
    init.mmi.overlay.rc

# ODM SKU permissions
$(foreach sku, dne dnej dnep ne nep, \
    $(eval PRODUCT_COPY_FILES += \
        frameworks/native/data/etc/android.hardware.nfc.ese.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/sku_$(sku)/android.hardware.nfc.ese.xml \
        frameworks/native/data/etc/android.hardware.se.omapi.ese.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/sku_$(sku)/android.hardware.se.omapi.ese.xml))

$(foreach sku, dne dnej ne, \
    $(eval PRODUCT_COPY_FILES += \
        $(LOCAL_PATH)/configs/permissions/unavail.android.hardware.sensor.barometer.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/sku_$(sku)/unavail.android.hardware.sensor.barometer.xml))

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/permissions/unavail.android.hardware.strongbox_keystore-thales.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/sku_dnej/unavail.android.hardware.strongbox_keystore-thales.xml

$(foreach sku, dnep nep, \
    $(eval PRODUCT_COPY_FILES += \
        frameworks/native/data/etc/android.hardware.sensor.barometer.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/sku_$(sku)/android.hardware.sensor.barometer.xml))

# LOCAL DEBUG ONLY - do not commit: boot logger to kpan
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/logger/arcfox-logger.rc:$(TARGET_COPY_OUT_SYSTEM)/etc/init/arcfox-logger.rc \
    $(LOCAL_PATH)/logger/arcfox-logger.sh:$(TARGET_COPY_OUT_SYSTEM)/bin/arcfox-logger.sh

# Overlay
PRODUCT_PACKAGES += \
    FrameworksResArcfox \
    SettingsProviderResArcfox \
    SettingsResArcfox \
    SystemUIResArcfox \
    WifiResArcfox

# Wi-Fi
TARGET_WIFI_VARIANTS := kiwi_v2

# PowerShare
PRODUCT_PACKAGES += \
    vendor.lineage.powershare-service.default

$(call soong_config_set,lineage_powershare,powershare_path,/sys/class/power_supply/wireless/device/tx_mode)

# Screen
TARGET_SCREEN_DENSITY := 420

# Sensors
$(call soong_config_set_bool,moto_sensors,secondary_touchscreen,true)
$(call soong_config_set_bool,moto_sensors,single_tap,true)

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.sensor.hinge_angle.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.hinge_angle.xml

PRODUCT_VENDOR_PROPERTIES += \
    ro.vendor.sensors.back_light_compensate=true \
    ro.vendor.sensors.front_light_compensate=true

# Moto CLI (cover display), used by Moto Camera flip features
PRODUCT_VENDOR_PROPERTIES += \
    ro.vendor.mot.hw.cli_density=360 \
    ro.vendor.mot.hw.lid=1

# Input: the cover panel sits on the half that flips over when folded, so the volume keys are
# upside down relative to it. Swap volume up/down while it is the active display.
PRODUCT_SYSTEM_PROPERTIES += \
    ro.input.volume_keys_flipped_displays=local:4630947043778501764

# Cover mirroring (cover_display_mode): Moto Camera shows its own preview on the cover, behind
# its own switch, so the framework leaves it alone. While open the cover sits upside down
# relative to the inner panel (it is on the half that flips over), so turn what is mirrored.
PRODUCT_SYSTEM_PROPERTIES += \
    ro.cover_mirror.excluded_camera_packages=com.motorola.camera5 \
    ro.cover_mirror.rotation=180

# Properties
PRODUCT_PACKAGES += \
    hardware.sku.XT2451-1.prop \
    hardware.sku.XT2451-2.prop \
    hardware.sku.XT2451-3.prop \
    hardware.sku.XT2451-5.prop \
    hardware.sku.XT2557-2.prop \
    hardware.sku.XT2557-3.prop

# Touch
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/idc/fts_ts.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/fts_ts.idc \
    $(LOCAL_PATH)/configs/idc/gdx_cli_0.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/gdx_cli_0.idc

# Vibrator
$(call soong_config_set,qti_vibrator,effect_lib,libqtivibratoreffect.moto_arcfox-richtap)
$(call soong_config_set_bool,qti_vibrator,use_effect_stream,true)

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += $(LOCAL_PATH)

# Inherit from motorola sm8650-common
$(call inherit-product, device/motorola/sm8650-common/common.mk)

# Inherit from vendor blobs
$(call inherit-product, vendor/motorola/arcfox/arcfox-vendor.mk)
