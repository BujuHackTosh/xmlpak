# Vendor Feature Bridge

**A Magisk module for declaring selected vendor software features.**

Vendor Feature Bridge is a maintained successor to the original xmlpak concept. It installs one Android permissions XML file containing a deduplicated set of vendor feature declarations. Android's Package Manager can then expose those declarations to apps that check for them.

## What this module does

- Installs `vendor_feature_bridge.xml` into `/system/etc/permissions/` through Magisk's systemless module mount.
- Declares a curated list of vendor software feature names.
- Uses a unique module ID: `vendor_feature_bridge`.
- Keeps the system partition untouched and can be disabled or removed from the Magisk app.

## What it does not do

A feature declaration is only a claim made to Package Manager. It does **not** install vendor applications, proprietary libraries, frameworks, services, drivers, firmware, codecs, hardware, or vendor-specific APIs. An app may appear in Google Play and still fail to install, launch, or work correctly.

It does not bypass Play Integrity, device certification, account restrictions, regional restrictions, or server-side compatibility checks.

## Compatibility

- Root manager: Magisk with flashable module ZIP support.
- Android: intended for modern Android releases, including Android 17 (API 37); real-device validation is still required.
- Other root managers: not officially supported or tested.

Android 17 support here means the module uses the standard systemless permissions XML location and a simple, static feature-declaration file. It is not a claim that every listed feature or dependent app works on every Android 17 device.

## Installation

1. Download the ZIP from the repository's Releases page.
2. In Magisk, choose **Modules → Install from storage** and select the ZIP.
3. Reboot.
4. Check the exposed feature list with:

   ```sh
   adb shell pm list features
   ```

5. Test the target app itself. A listed feature is not proof that the app's dependencies are present.

## Removal / recovery

Disable **Vendor Feature Bridge** in Magisk and reboot, or uninstall it from Magisk. If Android fails to boot, use Magisk's module-disable/recovery procedure for your root setup. The module is systemless; removing it restores the previous feature list after reboot.

## Known limitations and risks

- False-positive feature declarations can cause an app to offer functionality that the device cannot actually provide.
- Some apps check additional properties, signatures, services, libraries, hardware, or server-side allowlists.
- Other modules may declare the same features. Duplicate names are avoided within this module but cannot be controlled across modules.
- Android vendor feature names are not universal API guarantees.
- The module has not been certified across all Android 17 builds or devices.

## Build from source

The GitHub Actions workflow validates the XML, checks for duplicate feature names, and packages the module as a flashable ZIP. The ZIP is produced as a workflow artifact and attached to tagged releases.

## Credits

The original feature list and project concept originate from **xmlpak** by RKBDI and Tadi (j1505243). This repository is a maintained rewrite and repackaging of that concept.
