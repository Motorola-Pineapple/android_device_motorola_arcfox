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

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from arcfox device
$(call inherit-product, device/motorola/arcfox/device.mk)

# LOCAL DEBUG ONLY - do not commit
WITH_ADB_INSECURE := true

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME := lineage_arcfox
PRODUCT_DEVICE := arcfox
PRODUCT_MANUFACTURER := motorola
PRODUCT_BRAND := motorola
PRODUCT_MODEL := motorola razr 50 ultra

PRODUCT_GMS_CLIENTID_BASE := android-motorola
 

 PRODUCT_BUILD_PROP_OVERRIDES += \
    DeviceProduct="arcfox_g" \
    BuildDesc="arcfox_g-user 15 V2UXS35.47-37-3-5 437e61-610002 release-keys MV-277" \
    BuildFingerprint="motorola/arcfox_g/arcfox:15/V2UXS35.47-37-3-5/437e61-610002:user/release-keys"