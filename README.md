# xmlpak – a road to vendor apps

This is an experimental Android 17 compatibility branch of xmlpak. It preserves the upstream vendor feature XML declarations; it does **not** turn the device into another manufacturer's device or provide missing vendor frameworks, libraries, services, or hardware.

## What this module does

The module adds vendor-specific feature and permission XML declarations under `/system/etc/permissions`. Android's Package Manager can use these declarations when evaluating application requirements and Google Play compatibility.

**A feature declaration is only a compatibility hint.** It does not implement the feature. Applications may install and still fail at runtime.

## Requirements

- A current Magisk release with module support.
- A bootable Android 17 ROM.
- A recovery or boot-image backup and a way to disable/remove Magisk modules if the device fails to boot.

KernelSU/APatch support is not claimed or tested by this branch.

## Android 17 status

This branch is an initial compatibility-maintenance baseline, **not a verified Android 17 certification**. The XML declarations have been retained rather than indiscriminately rewritten. Android 17 compatibility must be established on a real Android 17 device by checking:

1. The module installs and mounts successfully.
2. Android boots without Package Manager errors.
3. The declared features appear in `pm list features`.
4. Play Store refreshes its device catalogue and exposes the intended apps.
5. Each installed vendor app launches and its required functions work.

Do not assume that a successful install means every vendor app works.

## Installation and rollback

1. Keep a copy of your current boot image and a known-good recovery/disable route.
2. Install the ZIP using the Magisk app's Modules installer.
3. Reboot and check Magisk's module status and Android logs.
4. If Android boot or core services misbehave, disable the module from Magisk safe mode/recovery or remove its module directory from `/data/adb/modules/xmlpak`, then reboot.

The original module's first-install Play Store data reset behaviour may apply depending on the installer path. Back up anything important and expect Play Store to refresh its catalogue. Avoid clearing Google Play Services data unless troubleshooting demonstrates it is necessary.

## Known limitations and risks

- False feature declarations can cause incompatible apps to be offered.
- Vendor applications may depend on proprietary services, libraries, privileged permissions, signatures, or hardware absent from the device.
- Play Store availability is not the same as Play Integrity or device certification.
- Other modules that modify the same permissions directory may conflict.
- Google Play may take time to refresh compatibility information.
- This branch has not been tested on physical Android 17 hardware; report device model, ROM build, Magisk version, logs, and the exact app tested when reporting issues.

## Upstream

Original project: https://github.com/Magisk-Modules-Repo/xmlpak
