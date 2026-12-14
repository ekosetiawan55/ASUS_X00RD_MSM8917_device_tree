# ASUS_X00RD (ASUS ZenFone Lite L1 / ZA550KL) device tree

Android 8.1 / TWRP device tree for the ASUS_X00RD (ZA550KL),
Qualcomm MSM8917 "sorod".

## Layout

```
.
├── BoardConfig.mk
├── Android.mk
├── AndroidProducts.mk
├── device.mk
├── full_ASUS_X00RD.mk
├── vendorsetup.sh
├── recovery.fstab
├── twrp.flags
├── system.prop
├── proprietary-files.txt
├── configs/          # stock vendor configuration files
├── prebuilt/
│   ├── kernel        # stock kernel blob
│   ├── dtb/          # 96 DTBs + index.tsv
│   └── dts/          # decompiled DTS + index.tsv
├── rootdir/          # stock recovery init files
└── sepolicy/         # stock platform and vendor policy
```

## Usage

Place this tree at `device/asus/ASUS_X00RD` inside an Android 8.1 or
TWRP (8.1) source tree, then:

```
source build/envsetup.sh
lunch full_ASUS_X00RD-userdebug
make -j$(nproc)
```

For a TWRP-only build, replace `full_base.mk` with
`vendor/omni/config/common.mk` in `full_ASUS_X00RD.mk`.

## Proprietary blobs

Not included in this repository. `proprietary-files.txt` lists every file
taken from the stock vendor image; extract them from a matching stock
firmware before building.

## Notes

- The tree was assembled from the stock firmware and validated statically;
  it has not been built yet.
- `prebuilt/kernel` is the stock kernel blob, kept intact so the bootloader
  keeps its stock DTB selection.
