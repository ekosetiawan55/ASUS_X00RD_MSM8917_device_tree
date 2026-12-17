#
# Device tree: ASUS_X00RD (ASUS ZenFone Lite L1 / ZA550KL)
# SoC: Qualcomm MSM8937 family ("sorod") - Adreno 308
# Stock base: Android 10 (Q) / QKQ1.191002.002 / WW_X00RD-17.07.2003.405-20200330
#
# All values below are derived from the stock firmware package
# UL-ASUS_X00R-WW-AOSP-17.07.2003.405-user.zip (see README.md for the
# evidence: boot.img header, system/vendor images, fstab.qcom, GPT).
#
# This tree replaces the old Android 8.1/TWRP tree: it targets AOSP 10,
# keeps the stock vendor partition (Treble) and uses the stock A10 kernel.
#

DEVICE_PATH := device/asus/ASUS_X00RD

# ------------------------------------------------------------------ platform
TARGET_ARCH               := arm64
TARGET_ARCH_VARIANT       := armv8-a
TARGET_CPU_ABI            := arm64-v8a
TARGET_CPU_VARIANT        := cortex-a53
TARGET_CPU_VARIANT_RUNTIME := cortex-a53
TARGET_CPU_SMP            := true

TARGET_2ND_ARCH        := arm
TARGET_2ND_ARCH_VARIANT := armv7-a-neon
TARGET_2ND_CPU_ABI     := armeabi-v7a
TARGET_2ND_CPU_ABI2    := armeabi
TARGET_2ND_CPU_VARIANT := cortex-a53
TARGET_2ND_CPU_VARIANT_RUNTIME := cortex-a53

TARGET_BOARD_PLATFORM      := msm8937
TARGET_BOOTLOADER_BOARD_NAME := ASUS_X00RD
TARGET_BOARD_PLATFORM_GPU  := qcom-adreno308

TARGET_USES_64_BIT_BINDER  := true
TARGET_SUPPORTS_64_BIT_APPS := true
TARGET_USES_QCOM_BSP      := true
BOARD_USES_QCOM_HARDWARE   := true
QCOM_HARDWARE_VARIANT      := msm8937

TARGET_OTA_ASSERT_DEVICE := ASUS_X00RD,ZA550KL,WW_X00RD
TARGET_COPY_OUT_VENDOR   := vendor

# Android 10 system-as-root: the system image is the rootfs and boot.img
# carries no ramdisk (stock boot.img header: ramdisk_size = 0).
BOARD_BUILD_SYSTEM_ROOT_IMAGE := true

# Extra mount points/directories that live in the rootfs on the stock device.
BOARD_ROOT_EXTRA_FOLDERS := asusfw xrom

# ------------------------------------------------------------------- kernel
# From stock boot.img header (Android boot image v0, page size 2048):
#   kernel_addr 0x80008000  ramdisk_addr 0x81000000  tags_addr 0x80000100
#   second_addr 0x80f00000
# kernel is Image.gz followed by the Qualcomm DTB collection (Image.gz-dtb),
# stored intact in prebuilt/kernel so the bootloader can pick the right DTB.
BOARD_KERNEL_BASE        := 0x80000000
BOARD_KERNEL_PAGESIZE    := 2048
BOARD_KERNEL_TAGS_OFFSET := 0x00000100
BOARD_RAMDISK_OFFSET     := 0x01000000
BOARD_SECOND_OFFSET      := 0x00f00000
BOARD_KERNEL_CMDLINE     := console=ttyHSL0,115200,n8 androidboot.console=ttyHSL0 androidboot.hardware=qcom msm_rtb.filter=0x237 ehci-hcd.park=3 lpm_levels.sleep_disabled=1 androidboot.bootdevice=7824900.sdhci earlycon=msm_hsl_uart,0x78B0000 androidboot.usbconfigfs=false firmware_class.path=/vendor/firmware_mnt/image loop.max_part=7

TARGET_PREBUILT_KERNEL      := $(DEVICE_PATH)/prebuilt/kernel
BOARD_KERNEL_IMAGE_NAME    := Image.gz-dtb
BOARD_INCLUDE_DTB_IN_BOOTIMG := false

# ---------------------------------------------------------------- partitions
# Sizes from the stock GPT (sector = 512 bytes). The system and vendor
# images in the A10 OTA match these exactly.
BOARD_BOOTIMAGE_PARTITION_SIZE     := 67108864    # 64 MiB
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 67108864    # 64 MiB
BOARD_SYSTEMIMAGE_PARTITION_SIZE   := 3460300800  # 3300 MiB
BOARD_VENDORIMAGE_PARTITION_SIZE   := 681574400   # 650 MiB
BOARD_CACHEIMAGE_PARTITION_SIZE    := 157286400   # 150 MiB
BOARD_PERSISTIMAGE_PARTITION_SIZE  := 33554432    # 32 MiB
BOARD_USERDATAIMAGE_PARTITION_SIZE := 0           # "grow" partition, size not in GPT
BOARD_FLASH_BLOCK_SIZE             := 131072      # 64 KiB

BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE  := ext4
TARGET_USERIMAGES_USE_EXT4         := true
TARGET_USERIMAGES_USE_F2FS        := false
TARGET_USES_MKE2FS               := true

# No dynamic partitions / super partition, no metadata partition on msm8937.
BOARD_USES_METADATA_PARTITION := false

# ----------------------------------------------------------------- recovery
TARGET_RECOVERY_FSTAB       := $(DEVICE_PATH)/recovery.fstab
TARGET_RECOVERY_PIXEL_FORMAT := "RGBX_8888"
TARGET_RECOVERY_DEVICE_DIRS := $(DEVICE_PATH)
RECOVERY_SDCARD_ON_DATA     := true

# TWRP appearance / hardware
TW_THEME              := portrait_hdpi
TW_SCREEN_BLANK_ON_BOOT := true
TW_EXTRA_LANGUAGES     := true
TW_DEFAULT_LANGUAGE   := en
TW_BRIGHTNESS_PATH    := /sys/class/backlight/panel0-backlight/brightness
TW_MAX_BRIGHTNESS     := 255
TW_DEFAULT_BRIGHTNESS := 200
TW_USE_MODEL_HARDWARE_ID_FOR_DEVICE_ID := true

# TWRP features
TW_INCLUDE_CRYPTO       := true
TW_INCLUDE_NTFS_3G      := true

TARGET_SCREEN_HEIGHT := 1280
TARGET_SCREEN_WIDTH  := 720

# --------------------------------------------------------------- sepolicy
# The stock A10 policy is stored verbatim under sepolicy/system (platform)
# and sepolicy/vendor for reference. Only sepolicy/device contains custom
# additions that are compiled into the build.
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/device
