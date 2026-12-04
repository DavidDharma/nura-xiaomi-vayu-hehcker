# pmaports overlay for the Xiaomi POCO X3 Pro (xiaomi-vayu)

Vibe-slopped port of mainline for vayu almost done in a ~~couple of days~~ 3 weeks, because my vayu decided to die right in the middle of the process...

The kernel version is 7.4-rc4. 
Built from the `vayu/7.4-rc4` branch of <https://github.com/hehcker/linux>

[Status of port](STATUS.md)

## Packages

| Package |                                                                                                                                                       Notes |
|---------------------------------------------------|-------------------------------------------------------------------------------------------------------------------|
| `device/testing/linux-postmarketos-qcom-sm8150`   | Kernel itself                                                                                                     |
| `device/testing/device-xiaomi-vayu`               | `deviceinfo`, UCM (HiFi and Voice Call), haptics and sensors setup, Waydroid sensor axes, `vayu-sim-slot`, camera names for WirePlumber. |
| `device/testing/firmware-xiaomi-vayu`             | Firmware from <https://github.com/hehcker/firmware-xiaomi-vayu>.                                                  |
| `temp/callaudiod`                                 | Call audio with the speaker and the earpiece in different UCM profiles. Follows the headphone and headset jacks.  |
| `temp/iio-sensor-proxy`                           | Opens the sensors before taking its D-Bus name, so phosh keeps auto-rotation after a restart.                     |
| `temp/libcamera` (`.partial`)                     | Sensor helpers and tuning files for the OV8856, IMX582, S5K3T2 and Hi-259. Defective pixel correction in the GPU debayer. |
| `temp/modemmanager`                               | Picks the right primary SIM slot when both slots have a SIM.                                                      |
| `temp/qcom-va-driver`                             | VA-API driver for Iris, with three fixes.                                                                         |
| `temp/waydroid-sensors`                           | Upstream master with a libssc backend. Motion sensors follow the rotation of the host output.                     |

- A `.partial` package only overwrites files of the pmaports package of the same name.

## Building

```sh
pmbootstrap init
./apply.sh
pmbootstrap build linux-postmarketos-qcom-sm8150 device-xiaomi-vayu
pmbootstrap install
```

### Credits

Sources used for patches were listed in [CREDITS.md](CREDITS.md)