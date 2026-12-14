# configs/ - stock vendor configuration files

Curated subset of files from the stock `vendor.img`, copied here so
`device.mk` can install them explicitly. The complete vendor image is kept
under `vendor/asus/ASUS_X00RD/proprietary/` and listed in
`../../proprietary-files.txt`.

| File(s) | Stock path |
|---|---|
| `fstab.qcom` | `/vendor/etc/fstab.qcom` |
| `media_codecs*.xml`, `media_profiles*.xml` | `/vendor/etc/` |
| `audio_effects.conf`, `audio_platform_info*.xml`, `audio_policy*.{conf,xml}`, `mixer_paths*.xml`, `*audio_policy_configuration.xml`, `default_volume_tables.xml`, `sound_trigger_*` | `/vendor/etc/` |
| `gps.conf`, `izat.conf`, `lowi.conf`, `xtwifi.conf`, `flp.conf` | `/vendor/etc/` |
| `thermal-engine.conf`, `msm_irqbalance.conf`, `public.libraries.txt` | `/vendor/etc/` |
| `wifi/*` | `/vendor/etc/wifi/` |
| `sensors/*` | `/vendor/etc/sensors/` |
| `permissions/*` | `/vendor/etc/permissions/` |
| `seccomp_policy/*` | `/vendor/etc/seccomp_policy/` |
| `etc/init/hw/*.rc` | `/vendor/etc/init/hw/` |
| `ueventd.rc` | `/vendor/ueventd.rc` |

`etc/init/hw/init.qcom.rc` is the stock init entry point (it imports
`init.target.rc`, `init.qcom.usb.rc`, `init.msm.usb.configfs.rc` and
`init.qcom.factory.rc`).
