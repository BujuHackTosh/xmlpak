# Vendor Feature Bridge

**A systemless Android root module that exposes a broad collection of vendor feature declarations.**

Vendor Feature Bridge retains the original xmlpak collection of vendor and device feature XML files. It also includes a consolidated `vendor_feature_bridge.xml` declaration file. The manufacturer-specific XML files are intentionally retained; only the Essential and Yota declarations/files have been removed.

## What this module does

- Installs the included XML files under `/system/etc/permissions/` through the root manager's systemless module mount.
- Exposes static feature and permission/library declarations to Android's Package Manager where those XML files are successfully mounted and parsed.
- Retains the broad original collection rather than limiting it to OnePlus declarations.
- Uses the module ID `vendor_feature_bridge`.

## What it does not do

A feature declaration is only metadata read by Android. It does **not** install vendor applications, proprietary libraries, frameworks, services, drivers, firmware, codecs, hardware, or vendor-specific APIs. A declaration can cause an app to believe a capability exists even when the required implementation is absent. Some XML files may reference libraries that are not present on the device; those references do not supply the missing library.

It does not bypass Play Integrity, device certification, account restrictions, regional restrictions, or server-side compatibility checks.

## Compatibility

- Root manager: designed for Magisk-compatible module installers, including KernelSU/KernelSU-Next where their module compatibility layer is enabled.
- Android: intended for modern Android releases, including Android 17 (API 37); real-device validation is still required.
- Device: not limited to OnePlus. The collection contains declarations originating from multiple manufacturers.

Successful installation does not by itself prove that the module's systemless overlay is active. Verify the module is enabled in the root manager, then check the effective permissions directory and Package Manager feature list after reboot.

## Installation

1. Download the ZIP from the repository's Releases page or the Actions build artifact.
2. Install it using the module-installation interface in Magisk or a compatible root manager.
3. Reboot.
4. Check the exposed feature list with:

   ```sh
   adb shell pm list features
   ```

5. Confirm the module overlay is active and test the target app itself. A listed feature is not proof that the app's dependencies are present.

## Removal / recovery

Disable **Vendor Feature Bridge** in your root manager and reboot, or uninstall it from the root manager. If Android fails to boot, use the root manager's module-disable/recovery procedure. The module is systemless; removing it should restore the previous feature declarations after reboot.

## Known limitations and risks

- False-positive feature declarations can cause an app to offer functionality that the device cannot actually provide.
- Some apps check additional properties, signatures, services, libraries, hardware, or server-side allowlists.
- Some XML declarations may duplicate features supplied by Android or another module.
- Android vendor feature names are not universal API guarantees.
- The module has not been certified across all Android 17 builds or devices.

## Build from source

The GitHub Actions workflow validates module metadata, parses every permissions XML file, checks the consolidated feature list for duplicate names, and rejects Essential/Yota declarations. It then packages the module as a flashable ZIP. The ZIP is produced as a workflow artifact and attached to tagged releases.

## Credits

The original feature list and project concept originate from **xmlpak** by RKBDI and Tadi (j1505243). This repository is a maintained rewrite and repackaging of that concept.
