# ASUS_X00RD (ASUS ZenFone Lite L1 / ZA550KL) device tree

Android 10 (Q) device tree for the ASUS_X00RD (ZA550KL), Qualcomm
MSM8937 family ("sorod", Adreno 308), 720x1280 panel, arm64.

Built for **AOSP 10** on top of the stock Android 10 firmware:

| | |
|---|---|
| Stock build | `QKQ1.191002.002` / `WW_X00RD-17.07.2003.405-20200330` |
| Stock package | `UL-ASUS_X00R-WW-AOSP-17.07.2003.405-user.zip` |
| Android | 10 (SDK 29, security patch 2020-03-05) |
| SoC | Qualcomm MSM8937 family (`ro.board.platform=msm8937`) |
| Kernel | prebuilt from stock `boot.img` (`Image.gz-dtb`, 100 appended DTBs) |
| Partitions | A-only, separate `system` and `vendor` (Treble), no dynamic partitions |

## Layout

```
.
├── BoardConfig.mk
├── Android.mk
├── AndroidProducts.mk
├── aosp_X00RD.mk            # product: lunch aosp_X00RD-userdebug
├── device.mk
├── extract-files.sh         # populate vendor/asus/ASUS_X00RD/proprietary
├── proprietary-files.txt    # 3429 entries from the stock A10 vendor image
├── system.prop
├── recovery.fstab           # AOSP recovery fstab (fs_mgr v2)
├── twrp.fstab, twrp.flags   # TWRP variant of the fstab
├── configs/                 # stock vendor configuration files (A10)
├── rootdir/                 # stock A10 rootfs init files
├── prebuilt/
│   ├── kernel               # stock A10 Image.gz-dtb
│   ├── dtb/                 # 100 DTBs + index.tsv
│   └── dts/                 # decompiled DTS + index.tsv
└── sepolicy/
    ├── device/              # custom policy compiled into the build
    ├── system/              # stock platform policy (reference)
    └── vendor/              # stock vendor policy (reference)
```

## Usage

Place this tree at `device/asus/ASUS_X00RD` inside an AOSP 10 source tree:

```
source build/envsetup.sh
lunch aosp_X00RD-userdebug
make -j$(nproc)
```

### Kernel

The stock A10 kernel is used (`prebuilt/kernel`, `Image.gz-dtb`). The
bootloader selects the correct DTB by `qcom,msm-id`/`qcom,board-id`; the
DTB collection is embedded in the kernel blob, so
`BOARD_INCLUDE_DTB_IN_BOOTIMG` is false. `prebuilt/dtb` and `prebuilt/dts`
are extracted copies for reference only (see `index.tsv`).

### Two ways to build

1. **System-only (recommended first step).** Keep the stock A10 vendor
   partition and build only the system image. The stock vendor is Treble
   compatible (`vendor/etc/vintf/manifest.xml`, target-level 2,
   sepolicy 29.0). No blob extraction is needed.
2. **Full build.** Run `./extract-files.sh` to copy the blobs from the
   extracted stock vendor image into `vendor/asus/ASUS_X00RD/proprietary`,
   then build the vendor image as well.

`extract-files.sh` expects the stock vendor tree at
`work/vendor_extract` by default (the vendor image extracted from the
firmware zip); pass a different source directory as the first argument.

### TWRP

The tree still contains the TWRP pieces (`twrp.fstab`, `twrp.flags`,
`TW_*` flags in `BoardConfig.mk`). For a TWRP build set
`TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/twrp.fstab` and use
`vendor/omni/config/common.mk` instead of the AOSP product makefile.

## How the tree was produced

Everything is derived from the stock firmware, not copied from another
device:

1. The OTA zip is extracted and `system`/`vendor` are decoded
   (`brotli` -> `sdat2img` -> ext4).
2. Partition sizes come from the stock GPT (the A10 images match the
   old A8.1 sizes exactly: system 3300 MiB, vendor 650 MiB, boot 64 MiB).
3. `boot.img` is parsed: base `0x80000000`, page size 2048,
   ramdisk size 0 (system-as-root), kernel cmdline copied from the header.
4. The kernel blob is split into `Image.gz` (via zlib) and the appended
   DTB collection (100 FDTs), which are decompiled with `libfdt`/pyfdt.
5. Properties, `fstab.qcom`, init scripts, VINTF manifests and sepolicy
   are taken from the extracted system/vendor images.
6. `proprietary-files.txt` is regenerated from the vendor image.

## Known limitations

- Not build-tested yet: this tree was produced without a full AOSP
  checkout.
- The stock vendor partition is VNDK-29 without a `ro.vndk.version`
  property (VNDK-lite style); `BOARD_VNDK_VERSION` is intentionally left
  unset.
- The stock vendor uses `forceencrypt=footer` on userdata; a custom build
  usually wants `encryptable=footer` (already done in `twrp.fstab`).
