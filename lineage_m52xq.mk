#
# Copyright (C) 2023 The LineageOS Project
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

# Inherit device configuration
$(call inherit-product, device/samsung/m52xq/device.mk)

# Inherit from the 64 bit configuration
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)

# Inherit from the common Open Source product configuration
TARGET_SUPPORTS_OMX_SERVICE := false
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base_telephony.mk)

# Inherit some common Lineage stuff
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Enable updating of APEXes
$(call inherit-product, $(SRC_TARGET_DIR)/product/updatable_apex.mk)

# Boot animation
TARGET_SCREEN_HEIGHT := 2400
TARGET_SCREEN_WIDTH := 1080

# NFC
TARGET_HAVE_SEC_NFC := true

# AxionAOSP flags
TARGET_ENABLE_BLUR := true
TARGET_INCLUDE_VIPERFX := true
TARGET_INCLUDES_LOS_PREBUILTS := false

# Devicr Props
AXION_CAMERA_REAR_INFO := 64,12,5
AXION_CAMERA_FRONT_INFO := 32
AXION_MAINTAINER := alvesdevz
AXION_PROCESSOR := Snapdragon_778G

BYPASS_CHARGE_SUPPORTED ?= false

PERF_GOV_SUPPORTED := false
PERF_DEFAULT_GOV := schedutil
PERF_ANIM_OVERRIDE := false

GPU_FREQS_PATH := /sys/class/kgsl/kgsl-3d0/devfreq/available_frequencies
GPU_MIN_FREQ_PATH := /sys/class/kgsl/kgsl-3d0/min_freq

HBM_SUPPORTED := false
HBM_NODE := /sys/class/backlight/panel0-backlight/hbm_mode

TORCH_STR_SUPPORTED := false

TARGET_NEEDS_DOZE_FIX := false

TARGET_USES_USLMK := false

TARGET_IS_LOW_RAM ?= false

## Device identifier. This must come after all inclusions
PRODUCT_NAME := lineage_m52xq
PRODUCT_DEVICE := m52xq
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-M526B
PRODUCT_MANUFACTURER := samsung
PRODUCT_GMS_CLIENTID_BASE := android-samsung

PRODUCT_SHIPPING_API_LEVEL := 30

# Vendor fingerprint
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildFingerprint="google/husky_beta/husky:16/BP41.250822.010/14082742:user/release-keys" \
    BuildDesc="m52xqins-user 11 RP1A.200720.012 M526BXXS7CYE1 release-keys"
