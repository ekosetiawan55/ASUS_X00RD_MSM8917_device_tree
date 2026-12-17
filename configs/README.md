# configs/ - stock vendor configuration files (Android 10)

Curated subset of files from the stock `vendor.img`
(`WW_X00RD-17.07.2003.405`), copied here so `device.mk` can install them
explicitly. The complete vendor image is kept under
`vendor/asus/ASUS_X00RD/proprietary/` and listed in `../proprietary-files.txt`.

| File(s) | Stock path |
|---|---|
| `fstab.qcom` | `/vendor/etc/fstab.qcom` |
| `media_codecs*.xml`, `media_profiles*.xml` | `/vendor/etc/` |
| `audio_effects.{conf,xml}`, `audio_platform_info*.xml`, `audio_policy*.{conf,xml}`, `mixer_paths*.xml`, `*audio_policy_configuration.xml`, `default_volume_tables.xml`, `sound_trigger_*` | `/vendor/etc/` |
| `gps.conf`, `izat.conf`, `lowi.conf`, `xtwifi.conf`, `flp.conf`, `sap.conf`, `xtra_root_cert.pem` | `/vendor/etc/` |
| `thermal-engine.conf`, `msm_irqbalance.conf`, `public.libraries.txt` | `/vendor/etc/` |
| `vintf/*` | `/vendor/etc/vintf/` |
| `camera/*` | `/vendor/etc/camera/` |
| `wifi/*` | `/vendor/etc/wifi/` |
| `sensors/*` | `/vendor/etc/sensors/` |
| `permissions/*` | `/vendor/etc/permissions/` |
| `seccomp_policy/*` | `/vendor/etc/seccomp_policy/` |
| `etc/init/hw/*.rc` | `/vendor/etc/init/hw/` |
| `ueventd.rc` | `/vendor/ueventd.rc` |

`etc/init/hw/init.qcom.rc` is the stock init entry point (it imports
`init.target.rc`, `init.qcom.usb.rc`, `init.msm.usb.configfs.rc`,
`init.qcom.factory.rc` and the AMT scripts).
