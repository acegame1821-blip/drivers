#!/system/bin/sh
# CustomPanVK read-only Android diagnostics. No root required.
# This script does not change system settings or install drivers.

set -u

section() { printf '\n===== %s =====\n' "$1"; }
prop() {
  value="$(getprop "$1" 2>/dev/null || true)"
  [ -n "$value" ] && printf '%s=%s\n' "$1" "$value"
}

section "Android build"
prop ro.product.manufacturer
prop ro.product.brand
prop ro.product.model
prop ro.product.device
prop ro.board.platform
prop ro.hardware
prop ro.build.version.release
prop ro.build.version.sdk
prop ro.build.version.incremental
prop ro.build.fingerprint
prop ro.product.cpu.abi
prop ro.product.cpu.abilist

section "Runtime"
printf 'shell=%s\n' "$SHELL"
printf 'uid='
id 2>/dev/null || true
printf 'uname='
uname -a 2>/dev/null || true

section "GPU renderer (if exposed)"
if command -v dumpsys >/dev/null 2>&1; then
  dumpsys SurfaceFlinger 2>/dev/null | grep -i -E 'GLES:|GL_RENDERER|Mali|Vulkan' | head -n 30 || true
fi
if command -v getprop >/dev/null 2>&1; then
  getprop 2>/dev/null | grep -i -E 'gpu|gralloc|vulkan|mali' | head -n 50 || true
fi

section "Mali kernel device node"
if [ -e /dev/mali0 ]; then
  ls -l /dev/mali0 2>/dev/null || true
  if [ -r /dev/mali0 ] && [ -w /dev/mali0 ]; then
    echo "/dev/mali0 is readable and writable by this shell"
  else
    echo "/dev/mali0 exists but is not both readable and writable by this shell"
  fi
else
  echo "/dev/mali0 is not visible to this shell"
fi

section "Vulkan tools"
if command -v vulkaninfo >/dev/null 2>&1; then
  echo "vulkaninfo found; summary follows"
  vulkaninfo --summary 2>&1 | head -n 100
else
  echo "vulkaninfo not installed"
fi
if command -v vkjson_info >/dev/null 2>&1; then
  vkjson_info 2>&1 | head -n 100
fi

section "Vulkan libraries (visible paths only)"
for d in /vendor/lib64/hw /system/lib64/hw /vendor/lib64 /system/lib64; do
  if [ -d "$d" ]; then
    ls "$d" 2>/dev/null | grep -i -E 'vulkan|mali' | sed "s#^#$d/#" | head -n 40
  fi
done

section "End"
echo "Diagnostics complete. Review the output before sharing; redact build fingerprints or other identifiers if desired."
