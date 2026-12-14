#
# Device tree: ASUS_X00RD (ASUS ZenFone Lite L1 / ZA550KL)
# SoC: Qualcomm MSM8917 "sorod" (reported by stock as msm8937 family)
# Stock base: Android 8.0.0 / OPR1.170623.032 / WW_Phone-15.01.1911.130-20191031
#
# All values below are derived from the stock firmware (boot.img header,
# gpt_main0.bin) - see ../../../../dokumentasi.md for the evidence.
#

DEVICE_PATH := device/asus/ASUS_X00RD

# ------------------------------------------------------------------ platform
TARGET_ARCH            := arm64
TARGET_ARCH_VARIANT    := armv8-a
TARGET_CPU_ABI         := arm64-v8a
TARGET_CPU_VARIANT     := cortex-a53
TARGET_CPU_VARIANT_RUNTIME := cortex-a53
TARGET_CPU_SMP         := true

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

TARGET_OTA_ASSERT_DEVICE := ASUS_X00RD,ZA550KL
TARGET_COPY_OUT_VENDOR   := vendor

# ------------------------------------------------------------------- kernel
# From boot.img/recovery.img header (Android boot image v0, page 2048):
#   kernel_addr 0x80008000  ramdisk_addr 0x81000000  tags_addr 0x80000100
#   second_addr 0x80f00000
# mkbootimg computes: kernel = base + 0x00008000, ramdisk = base + 0x01000000,
# second = base + 0x00f00000, tags = base + 0x00000100.
BOARD_KERNEL_BASE          := 0x80000000
BOARD_KERNEL_PAGESIZE      := 2048
BOARD_KERNEL_TAGS_OFFSET   := 0x00000100
BOARD_RAMDISK_OFFSET      := 0x01000000
BOARD_SECOND_OFFSET       := 0x00f00000
BOARD_KERNEL_CMDLINE       := console=ttyHSL0,115200,n8 androidboot.console=ttyHSL0 androidboot.hardware=qcom msm_rtb.filter=0x237 ehci-hcd.park=3 lpm_levels.sleep_disabled=1 androidboot.bootdevice=7824900.sdhci earlycon=msm_hsl_uart,0x78B0000 buildvariant=user

# Kernel region = gzip arm64 Image followed by 96 Qualcomm DTBs (no padding).
# Keeping the blob intact lets the bootloader pick the right DTB by
# qcom,msm-id / qcom,board-id exactly like the stock boot image.
TARGET_PREBUILT_KERNEL     := $(DEVICE_PATH)/prebuilt/kernel
BOARD_KERNEL_IMAGE_NAME   := Image.gz-dtb
BOARD_INCLUDE_DTB_IN_BOOTIMG := false

# ---------------------------------------------------------------- partitions
# Sizes from gpt_main0.bin (sector = 512 bytes)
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
TARGET_USERIMAGES_USE_F2FS         := false
TARGET_USES_MKE2FS                := true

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
# Stock policy is stored verbatim under sepolicy/ for reference.
# When building a ROM, point the build at your own sepolicy tree instead.
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor
BOARD_PLAT_PRIVATE_SEPOLICY_DIR += $(DEVICE_PATH)/sepolicy/system
