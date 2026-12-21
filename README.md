# CustomPanVK

CustomPanVK is a device-focused compatibility and diagnostics project for Android Vulkan workloads on the TECNO CAMON 20 Pro 5G (MediaTek Dimensity 8050, ARM Mali-G77 MC9).

## Status: early development

This repository does **not** currently contain a replacement GPU driver or an installable driver package. The first milestone is safe device identification and compatibility validation. No system libraries, firmware, kernel modules, or vendor files are modified.

## Target device

- Device: TECNO CAMON 20 Pro 5G
- SoC: MediaTek Dimensity 8050
- GPU target: ARM Mali-G77 MC9 (Valhall v9, Job Manager)
- Android: unknown on the test device; the manufacturer originally shipped it with Android 13
- Root: unknown; initial diagnostics are designed to run without root

## First step: collect diagnostics

Run the script from Termux:

    pkg update
    pkg install git
    git clone https://github.com/acegame1821-blip/drivers.git
    cd drivers
    sh tools/collect-device-info.sh

The script prints Android build properties, ABI, GPU renderer strings when available, Vulkan utility output when installed, and whether the Mali device node is visible/readable. It does not require root and does not change device settings.

If you have Termux installed, you can optionally install the Vulkan utility package available for your repository and rerun the script. Do not share serial numbers, IMEI values, account identifiers, or other private data.

## Driver strategy

CustomPanVK will investigate Mesa PanVK on the existing Android mali_kbase kernel interface. The project will not replace the vendor kernel driver or bundle proprietary firmware. Mali-G77 support must be tested against the exact phone's kernel/userspace combination before any emulator profile is marked compatible.

## Planned milestones

1. [x] Identify target hardware and create a non-root diagnostic script.
2. [ ] Collect a diagnostic report from the target phone.
3. [ ] Verify the GPU product ID, kernel driver interface, Android API level, and Vulkan loader.
4. [ ] Build or adapt an arm64 PanVK test package only after compatibility is established.
5. [ ] Test Vulkan enumeration and basic rendering outside emulators.
6. [ ] Evaluate Winlator, Mobox, Termux/Termux-box, and GameHub integration separately.
7. [ ] Publish reproducible builds, checksums, limitations, and rollback instructions.

## Important

A Vulkan driver cannot be made compatible merely by renaming a library or changing a driver label. The userspace driver, Android Vulkan loader, kernel interface, GPU architecture, and emulator's graphics translation path must agree. No performance or compatibility claims will be made without test logs.

## References

- [TECNO CAMON 20 Pro 5G specifications](https://www.tecno.com/ph/phones/tech-specs/techspecs/camon-20-pro-5g-10/)
- [Mesa Panfrost/PanVK documentation](https://panfrost.freedesktop.org/)
- [PanVK for Mali on Android (upstream community work)](https://github.com/JimVulkan/mali-panvk)
- [Android PanVK on mali_kbase](https://github.com/zenithblue-oss/panvk-kbase-android)

## License

No third-party driver code is copied into this repository at this stage. A project license will be selected before distributing original source or binaries.
