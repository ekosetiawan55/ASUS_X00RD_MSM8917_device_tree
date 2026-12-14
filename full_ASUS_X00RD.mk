#
# Product definition for ASUS_X00RD (ZA550KL)
#
# This is a full ROM product. For a TWRP-only build, replace
# full_base.mk with vendor/omni/config/common.mk (twrp-8.1).
#

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)
$(call inherit-product, device/asus/ASUS_X00RD/device.mk)

PRODUCT_NAME   := full_ASUS_X00RD
PRODUCT_DEVICE := ASUS_X00RD
PRODUCT_BRAND  := asus
PRODUCT_MODEL  := ASUS_X00RD
PRODUCT_MANUFACTURER := asus

PRODUCT_GMS_CLIENTID_BASE := android-asus
TARGET_SUPPORTS_32_BIT_APPS := true
PRODUCT_DEFAULT_LANGUAGE := en
PRODUCT_DEFAULT_REGION   := US

# Stock identity (reference only - real values come from the build)
PRODUCT_BUILD_PROP_OVERRIDES += \
    TARGET_DEVICE=ASUS_X00RD \
    PRODUCT_NAME=WW_X00RD
