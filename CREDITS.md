# all sources/references for patches in pmaports and kernel

to be honest, ive put together a list of everything that was taken or used as a reference for some feature or fix:

# Kernel

| Source | What was taken |
|---|---|
| Ali Nasrullayev — [Nura qualcomm-sm8150/linux `sm8150/7.0-wip`](https://gitlab.nura.eco/soc/qualcomm-sm8150/linux/-/tree/sm8150/7.0-wip); OTG — [sdm845-mainline a85e3c5](https://gitlab.com/sdm845-mainline/linux/-/commit/a85e3c5944f2e3ff79875a8975ac49a2681f5fe9) | Initial port |
| map220v — [Nura `sm8150/7.0-wip`](https://gitlab.nura.eco/soc/qualcomm-sm8150/linux/-/tree/sm8150/7.0-wip) | SM8150 sound machine driver, SLIMbus and APR nodes, PM8150B fuel gauge |
| Stephan Gerhold, Vincent Knecht — [msm8916-mainline/linux](https://github.com/msm8916-mainline/linux) | q6voice drivers (q6mvm, q6cvp, q6cvs, Voice DAI), RX/TX ports |
| Otto Pflüger — [msm8953-mainline/linux](https://github.com/msm8953-mainline/linux) | VoiceMMode1 DAI |
| Richard Acayan, Joel Selvaraj — [sdm845-mainline/linux](https://gitlab.com/sdm845-mainline/linux) | CVD 2.3, topology IDs, SLIMBUS0 controls; fuel gauge driver |
| Casey Connolly — [Nura `sm8150/7.0-wip`](https://gitlab.nura.eco/soc/qualcomm-sm8150/linux/-/tree/sm8150/7.0-wip), [Kumar-Jy/linux](https://github.com/Kumar-Jy/linux) | `qcom_smbx` charger driver (SMB5), `qcom_fg` fixes |
| Elmo Todurov (cizra) — [cizra/sm-8150-linux](https://gitlab.nura.eco/cizra/sm-8150-linux) | OV8856 camera (DT, driver, CSIPHY), SMB5 fixes, battery data, USB-C role |
| Andrew Gigena — [Nura `sm8150/7.0-wip`](https://gitlab.nura.eco/soc/qualcomm-sm8150/linux/-/tree/sm8150/7.0-wip) | SM8150 CAMSS, IPA, ICE for UFS |
| Kumar-Jy — [Kumar-Jy/linux](https://github.com/Kumar-Jy/linux) (`nabu/7.3.y`, `nabu/7.4.y`, `sm8150/7.3.y`), e.g. [929ccad](https://github.com/Kumar-Jy/linux/commit/929ccade720649ce03a641286249f085cb4ed0b2), [nabu-iris.dtsi](https://github.com/Kumar-Jy/linux/blob/nabu/7.3.y/arch/arm64/boot/dts/qcom/sm8150-xiaomi-nabu-iris.dtsi) | Iris: SM8150/VPU5, VP9, 10-bit, decode order; GPU-DDR bandwidth; fastrpc legacy ctx id; rpmh revert |
| Xilin Wu — [radxa qcom-va-driver 0004](https://github.com/radxa-pkg/qcom-va-driver/blob/ee8622c/patches/0004-media-iris-Preserve-timestamps-on-error-buffers.patch) (and the idea of [0005](https://github.com/radxa-pkg/qcom-va-driver/blob/ee8622c/patches/0005-media-iris-Recycle-decoder-buffers-for-non-display-p.patch)) | Iris: timestamps on error buffers |
| Robin Snyders, Piyush Raj Chouhan — [lore 20261003150559.6926-2](https://lore.kernel.org/all/20261003150559.6926-2-pc1598@mainlining.org/) | fastrpc: sensors PD message buffer from the remote heap |
| Nicola Guerrera, panpanpanpan/panpantepan, Piyush Raj Chouhan — [Nura `sm8150/7.0-wip`](https://gitlab.nura.eco/soc/qualcomm-sm8150/linux/-/tree/sm8150/7.0-wip) | `sm8150.config`, RTC, charger nodes, fg build, EFI.config |
| Jianhua Lu, Degdag Mohamed, Dmitry Baryshkov — [Nura `sm8150/7.0-wip`](https://gitlab.nura.eco/soc/qualcomm-sm8150/linux/-/tree/sm8150/7.0-wip) | DRM notifier for touch; WCD9340 in DT; DSI sync |
| Peder Bergan — [lore 20261119-fix-schedstats-bindgen-layout-v1-1](https://lore.kernel.org/r/20261119-fix-schedstats-bindgen-layout-v1-1-0599dd230ffd@gmail.com), [Rust-for-Linux #1269](https://github.com/Rust-for-Linux/linux/issues/1269) | `sched_statistics` alignment in bindgen |
| Anandu Krishnan E, Srinivas Kandagatla — [lore v4 3/3](https://lore.kernel.org/all/20261117-interrupted-invoke-v4-v4-3-2320a8a7eda2@oss.qualcomm.com/), [patchwork series 1213668](https://patchwork.kernel.org/project/linux-arm-msm/list/?series=1213668) (not merged) | fastrpc: save and restore interrupted invocations (3 patches) |
| Armandas Kvietkus — [lore v3 1/2](https://lore.kernel.org/r/20260924-upstream-s5k3t2-v3-1-a5c58dfcec29@proton.me), [2/2](https://lore.kernel.org/r/20260924-upstream-s5k3t2-v3-2-a5c58dfcec29@proton.me) | S5K3T2 front camera driver and binding |
| the phone's vendor camera module data | register tables and gain formulas of the IMX582 and Hi-259, wiring of the cameras, QSC table location in the IMX582 module EEPROM |
| CFM880 — [nabu-iris dd5ff82](https://github.com/CFM880/nabu-iris/commit/dd5ff82), [d4bd73e](https://github.com/CFM880/nabu-iris/commit/d4bd73e), [c45c31f](https://github.com/CFM880/nabu-iris/commit/c45c31f1d619beb94b571c939df909f70f3ad16b); [iris-vaapi](https://github.com/CFM880/iris-vaapi) | reference for our own Iris commits (DT, power, encoder) |

## Userspace and packages

| Source | What was taken |
|---|---|
| [cizra/pmaports](https://gitlab.nura.eco/cizra/pmaports) (Elmo Todurov) | `deviceinfo_flash_kernel_on_update` (`f91a48a3d`); OV8856 sensor helper for [libcamera](https://gitlab.freedesktop.org/camera/libcamera) (`23ae438a7`, branch `vayu-test-merge`; [patchwork 26802](https://patchwork.libcamera.org/patch/26802/)) |
| j4niwzis — [libcamera series 6099](https://patchwork.libcamera.org/series/6099/) (not merged) | reference for the IMX582 sensor helper and properties |
| [radxa-pkg/qcom-va-driver](https://github.com/radxa-pkg/qcom-va-driver) | VA-API driver for Iris |
| pmaports google-sargo (Richard Acayan) — [no-hexagonrpcd-on-suspend.sh](https://ayakael.net/forge/pmaports/src/commit/bb5d9920e19c018b0ed69e2710b147c210aa5b4c/device/testing/device-google-sargo/no-hexagonrpcd-on-suspend.sh) | idea: `hexagonrpcd` and the DSP crash on resume |
