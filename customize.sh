#!/system/bin/sh

ui_print "================================"
ui_print "  Installing RESCUE v1.0"
ui_print "  Recovery Engine for Saving Critical User Elements"
ui_print "================================"
ui_print ""

if [ "$(id -u)" != "0" ]; then
  ui_print "[ERROR] Root required"
  abort
fi

ui_print "[INFO] Device: $(getprop ro.product.model)"
ui_print "[INFO] Android: $(getprop ro.build.version.release)"
ui_print "[INFO] ZIPFILE: $ZIPFILE"
ui_print "[INFO] MODPATH: $MODPATH"
ui_print ""

# Create module directory
mkdir -p "$MODPATH"

# Extract all files from ZIP to MODPATH
ui_print "[INFO] Extracting files from ZIP..."
unzip -o "$ZIPFILE" -d "$MODPATH" >/dev/null 2>&1

# Set permissions
chmod 755 "$MODPATH/rescue"
chmod 755 "$MODPATH/help"
chmod 644 "$MODPATH/exclude"

ui_print "[OK] Files extracted to module directory"
ui_print ""

# Copy helper script to /sdcard/
if [ -f "$MODPATH/help" ]; then
  cp "$MODPATH/help" "/sdcard/help"
  chmod 755 "/sdcard/help"
  ui_print "[OK] Helper script installed to /sdcard/help"
else
  ui_print "[ERROR] Helper script not found"
  abort
fi

# Verify main script
if [ -f "$MODPATH/rescue" ]; then
  ui_print "[OK] Main script installed"
else
  ui_print "[ERROR] Main script installation failed"
  abort
fi

ui_print ""
ui_print "================================"
ui_print "  Installation Complete!"
ui_print "================================"
ui_print ""
ui_print "Usage in TWRP:"
ui_print "  1. Boot to TWRP"
ui_print "  2. Decrypt /data (enter PIN)"
ui_print "  3. Open Terminal (Advanced → Terminal)"
ui_print "  4. Run: /sdcard/help"
ui_print ""
ui_print "For portable use (no module):"
ui_print "  1. Copy rescue folder to /sdcard/"
ui_print "  2. Copy /sdcard/rescue/help to /sdcard/help"
ui_print "  3. Run: /sdcard/help"
ui_print "================================"