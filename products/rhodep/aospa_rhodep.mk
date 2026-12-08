# SPDX-License-Identifier: Apache-2.0

ifeq (aospa_rhodep,$(TARGET_PRODUCT))

TARGET_BOARD_PLATFORM := blair
TARGET_USES_KERNEL_PLATFORM := false

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base_telephony.mk)
$(call inherit-product, device/motorola/rhodep/device.mk)

TARGET_USES_BLUR := true
$(call inherit-product, vendor/aospa/target/product/aospa-target.mk)

ifeq ($(TARGET_BUILD_VARIANT),userdebug)
PRODUCT_NOT_DEBUGGABLE_IN_USERDEBUG :=
PRODUCT_SYSTEM_PROPERTIES += \
    ro.adb.secure=0 \
    persist.sys.usb.config=adb
endif

PRODUCT_BRAND := motorola
PRODUCT_DEVICE := rhodep
PRODUCT_MANUFACTURER := motorola
PRODUCT_MODEL := moto g82 5G
PRODUCT_NAME := aospa_rhodep

PRODUCT_GMS_CLIENTID_BASE := android-motorola

PRODUCT_BUILD_PROP_OVERRIDES += \
    DeviceProduct=rhodep \
    SystemName=rhodep

TARGET_BOOT_ANIMATION_RES := 1080

endif
