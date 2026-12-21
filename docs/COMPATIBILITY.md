# Compatibility notes

## Mali-G77 is not the same as later Valhall GPUs

The Mali-G77 is first-generation Valhall (Mesa/Panfrost architecture v9) and uses the Job Manager frontend. Later Mali GPUs may use the Command Stream Frontend. A build targeting a later frontend is not automatically suitable for the G77.

## Existing Android PanVK work

Community projects exist that adapt Mesa PanVK to Android's vendor mali_kbase kernel interface. Their GPU support tables and test coverage differ. One project reports G77 testing; another currently describes its universal build around Bifrost and later Valhall/5th-generation families but does not list G77 in its tested set. Treat this as a test target, not a guarantee.

## Required validation before packaging

- Exact GPU product ID and kernel driver version.
- Android API level and arm64 ABI.
- Whether the system Vulkan loader can enumerate the stock vendor driver.
- Whether a PanVK build can open the kernel interface and enumerate a physical device.
- Whether swapchain creation and a simple rendering test work.
- Whether each emulator actually loads the selected Vulkan ICD and uses it for its graphics path.

## Emulator profiles

Winlator, Mobox, Termux/Termux-box, and GameHub have different launchers, container setups, translation layers, and Vulkan-loading behavior. CustomPanVK must test each separately. A successful vulkaninfo result in Termux does not prove that an emulator will load the driver.

## Safety and rollback

Do not overwrite files under /vendor, /system, or other read-only partitions. Do not replace the system Vulkan loader. Prefer an app/container-scoped test configuration and preserve the stock driver as the fallback. Do not flash a kernel or vendor image as part of this project.
