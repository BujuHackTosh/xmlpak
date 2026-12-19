#!/system/bin/sh

# Magisk installer customization for Vendor Feature Bridge.
SKIPUNZIP=0

ui_print "- Vendor Feature Bridge"
ui_print "- Installs a static vendor feature declaration list"
ui_print "- Android API: ${API:-unknown}"

if [ -z "${MAGISK_VER_CODE:-}" ]; then
  abort "! Magisk installer environment not detected."
fi

if [ "${API:-0}" -lt 23 ]; then
  abort "! Android 6.0 (API 23) or newer is required."
fi

if [ ! -f "$MODPATH/system/etc/permissions/vendor_feature_bridge.xml" ]; then
  abort "! Feature declaration XML is missing from the module ZIP."
fi

ui_print "- No vendor binaries or system files will be replaced"
