#
# Android.mk - device tree entry point
#

LOCAL_PATH := $(call my-dir)

ifneq ($(filter ASUS_X00RD,$(TARGET_DEVICE)),)
include $(call all-makefiles-under,$(LOCAL_PATH))
endif
