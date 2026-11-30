# Main Status

- Device: POCO X3 Pro (vayu)

> [!IMPORTANT]
> **This description is for reference only. It does not represent any commitment to develop Linux on POCO X3 Pro in any way, nor does it mean that all functions will be available or development will be completed forever. You should not buy this device for the purpose of using Linux on it, and hope that it will have complete functions in the end. The functions available today should be considered as the most you can get. We should take this into consideration when purchasing.**

✅ works · ⚠️ works with limits · ❌ does not work · ❔ not tested

| Feature                | Notes                                                       | Status |
|------------------------|-------------------------------------------------------------|--------|
| ⌨️ Side buttons        |                                                             | ✅     |
| 🖥️ Display             |                                                             | ✅     |
| 👆 Touch               |                                                             | ✅     |
| 🎆 GPU                 |                                                             | ✅     |
| 🎞️ Video decode/encode |                                                             | ✅     |
| 📦 UFS                 |                                                             | ✅     |
| 📞 Cellular Calls      | VoLTE also works                                            | ✅     |
| 📶 Cellular Data       |                                                             | ✅     |
| 💬 SMS                 |                                                             | ✅     |
| 🔁 Dual SIM            | only one SIM at a time, switching needs a reboot            | ⚠️     |
| 🛜 Wi-Fi               |                                                             | ✅     |
| 🔵 Bluetooth           |                                                             | ✅     |
| 🛰️ GPS                 |                                                             | ✅     |
| 🪵 USB                 |                                                             | ✅     |
| 🔊 Audio               |                                                             | ✅     |
| 🧭 Sensors             |                                                             | ✅     |
| 🔋 Battery             | inaccurate                                                  | ⚠️     |
| 🔌 Charging            | slow, up to 10w                                             | ⚠️     |
| 💤 Suspend             | s2idle only, no deep sleep                                  | ⚠️     |
| 📳 Vibration motor     |                                                             | ✅     |
| 🔦 Flashlight          |                                                             | ✅     |
| 📸 Camera Flash        |                                                             | ❌     |
| 📸 Camera              | no autofocus on the main camera, no depth camera            | ⚠️     |
| 🏷️ NFC                 |                                                             | ✅     |
| 🧬 Fingerprint scanner |                                                             | ❌     |

# Detailed status

## 🔊 Audio

| Feature                | Notes                                        | Status |
|------------------------|----------------------------------------------|--------|
| 🔉 Speakers            |                                              | ✅     |
| 🔉 Earpiece            |                                              | ✅     |
| 🎧 AUX                 |                                              | ✅     |
| 🎙️ Headset Mic         |                                              | ✅     |
| 🎙️ Internal Bottom Mic |                                              | ✅     |
| 🎙️ Internal Top Mic    |                                              | ❌     |
| 📞 Call audio          | follows the headphones when plugged in or out | ✅     |

## 🧭 Sensors

| Feature                | Notes                                       | Status |
|------------------------|---------------------------------------------|--------|
| 🧭 Accelerometer       | auto rotation in Phosh                      | ✅     |
| 🧭 Gyroscope           |                                             | ✅     |
| 🧭 Light sensor        | auto brightness in Phosh                    | ✅     |
| 🧭 Magnetometer        |                                             | ✅     |
| 🧭 Proximity           | screen dimming during a call                | ✅     |

## 📸 Camera

| Feature                     | Notes                                     | Status |
|-----------------------------|-------------------------------------------|--------|
| 📸 Rear ultra-wide (OV8856) |                                           | ✅     |
| 📸 Rear main (IMX582)       | no autofocus, 12 MP (48 MP: see below)    | ⚠️     |
| 📸 Rear macro (HI259)       |                                           | ✅     |
| 📸 Rear depth (OV02B1B)     | useless?                                  | ❌     |
| 📸 Front (S5K3T2)           |                                           | ✅     |

## 🪵 USB

| Feature                         | Notes                                     | Status |
|---------------------------------|-------------------------------------------|--------|
| 🪵 USB-Fn (Charging & MTP)      |                                           | ✅     |
| 🪵 USB-Host (OTG)               |                                           | ✅     |

## 🎞️ Video decode/encode

Available by iris driver. VA-API is available by [qcom-va-driver](https://github.com/radxa-pkg/qcom-va-driver)

| Feature   | Notes                         | Status |
|-----------|-------------------------------|--------|
| H264      |                               | ✅     |
| H265      |                               | ✅     |
| VP9       | Decoding Only                 | ⚠️     |
| VP8       | Unsupported in iris driver    | ❌     |
| AV1       | Unsupported by platform       | ❌     |

# Known issues and notes

## Switching the SIM (dual SIM)

The modem runs dual SIM dual standby. Only one SIM is in use: by default the first slot that has a card. To use the other one:

```sh
sudo /usr/libexec/vayu-sim-slot set 2   # or 1
sudo reboot
```

- The choice is kept across boots.
- Switching while the modem is running does not work: the modem is left without service until it restarts.
- Do not use `mmcli --set-primary-sim-slot`.
- If the saved slot has no usable SIM, the default selection is used.

## Refresh rate

The panel offers 120, 90, 60, 50, 48 and 30 Hz.

### Phosh
Phosh display settings can't switch it, because phoc only applies the preferred mode. Use this instead:

```sh
wlr-randr --output DSI-1 --custom-mode 1080x2400@60Hz # or 30, 90, etc
```

- It is lost when phoc restarts.
- On Gnome/Plasma and it's mobile version switching works fine.

## Cameras

- The focus actuator of the main camera is not driven, because the software ISP has no autofocus. The lens stays at its rest position, so its pictures are soft at any distance.

## Main camera 48 MP mode

The main camera (IMX582) has a full resolution 8000x6000 mode at 15 fps. It is off in the device tree: the libcamera software ISP would use it for every picture larger than 1920x1080, so previews in apps such as Snapshot would drop to 15 fps.

To turn it on, add its link frequency to the IMX582 endpoint in `arch/arm64/boot/dts/qcom/sm8150-xiaomi-vayu-common.dtsi` of the kernel tree:

```diff
 			imx582_ep: endpoint {
 				data-lanes = <1 2 3 4>;
-				/*
-				 * Without 1049400000 (8000x6000 at 15 fps): the
-				 * software ISP would pick that mode for every
-				 * output larger than 1920x1080.
-				 */
-				link-frequencies = /bits/ 64 <597600000 432300000
-							     192450000>;
+				link-frequencies = /bits/ 64 <1049400000 597600000
+							     432300000 192450000>;
 				remote-endpoint = <&csiphy1_ep>;
```


## GPS

According to Nura Wiki:

> To use and test GPS functions, make sure a SIM card is inserted (mmcli v1.22.x), GPS is enabled in mmcli, geoclue is executed. Then disable suspend, go outside for 15min. until you get a fix.

## Suspend and battery life

- The phone suspends (s2idle) and resumes. The SoC still does not reach its deepest sleep state, so standby drain is high.

## Calls

- There is no Android audio calibration (noise suppression, echo cancellation tuning).

## Sensors

- Auto rotation tested in gnome, phosh, plasma (and mobile).
- Auto brightness tested only in phosh.
- All sensors are available in waydroid with patched waydroid-sensors package. 

## NFC

- Available with neard or nfctool, see [Nura Wiki](https://wiki.nura.eco/wiki/NFC) page.