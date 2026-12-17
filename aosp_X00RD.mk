#
# Product definition for ASUS_X00RD (ZA550KL) - AOSP 10
#
# lunch aosp_X00RD-userdebug
#
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base_telephony.mk)
$(call inherit-product, device/asus/ASUS_X00RD/device.mk)

PRODUCT_NAME         := aosp_X00RD
PRODUCT_DEVICE       := ASUS_X00RD
PRODUCT_BRAND        := asus
PRODUCT_MODEL        := ASUS_X00RD
PRODUCT_MANUFACTURER := asus

# The device shipped with Android 8.0 (API 26).
PRODUCT_SHIPPING_API_LEVEL := 26

# 5.45" 720x1280 panel (~295 ppi).
PRODUCT_AAPT_CONFIG      := normal
PRODUCT_AAPT_PREF_CONFIG := xhdpi

PRODUCT_GMS_CLIENTID_BASE := android-asus
PRODUCT_DEFAULT_LANGUAGE := en
PRODUCT_DEFAULT_REGION   := US
