#!/bin/sh
# Print the name of the internal panel's backlight device (e.g. amdgpu_bl1,
# intel_backlight). Used by the brightness keybinds and the Quickshell
# brightness slider so neither hardcodes a machine-specific name.
# Native GPU drivers win over vendor/ACPI fallbacks; otherwise take the first.
for prefix in amdgpu_bl intel_backlight nvidia_wmi_backlight acpi_video; do
  for dev in /sys/class/backlight/"$prefix"*; do
    if [ -e "$dev" ]; then
      basename "$dev"
      exit 0
    fi
  done
done
first=$(ls /sys/class/backlight 2>/dev/null | head -n 1)
[ -n "$first" ] && echo "$first"
exit 0
