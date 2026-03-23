#!/system/bin/sh

ui_print "================================"
ui_print "  Uninstalling RESCUE"
ui_print "  Recovery Engine for Saving Critical User Elements"
ui_print "================================"
ui_print ""

# Remove helper script from /sdcard
if [ -f "/sdcard/help" ]; then
  rm -f "/sdcard/help"
  ui_print "[OK] Removed /sdcard/help"
else
  ui_print "[INFO] /sdcard/help not found (already removed)"
fi

# Remove portable folder if user installed that way
if [ -d "/sdcard/rescue" ]; then
  ui_print "[INFO] Portable folder found at /sdcard/rescue"
  ui_print "[INFO] Keeping /sdcard/rescue in case you want to reuse it"
  ui_print "[INFO] To fully remove: manually delete /sdcard/rescue"
fi

# Clean up any leftover temp files
rm -f /tmp/rescue_apps_*.txt /tmp/rescue_filtered_*.txt /tmp/rescue-log.txt 2>/dev/null
ui_print "[OK] Cleaned up temporary files"

# Preserve user backups (IMPORTANT!)
if [ -d "/sdcard/DataBackup" ]; then
  ui_print ""
  ui_print "================================"
  ui_print "  ⚠️  Your backups are SAFE!"
  ui_print "================================"
  ui_print ""
  ui_print "[INFO] Backup folder found: /sdcard/DataBackup"
  ui_print "[INFO] This folder was NOT deleted."
  ui_print "[INFO] Your app data backups are preserved."
  ui_print ""
  ui_print "[INFO] To keep your backups:"
  ui_print "  • Copy /sdcard/DataBackup to PC or external SD"
  ui_print "  • Or leave it on internal storage for future use"
  ui_print ""
  ui_print "[INFO] To delete backups manually:"
  ui_print "  rm -rf /sdcard/DataBackup"
  ui_print "================================"
else
  ui_print "[INFO] No backup folder found at /sdcard/DataBackup"
fi

ui_print ""
ui_print "================================"
ui_print "  RESCUE Uninstalled Successfully!"
ui_print "================================"
ui_print ""
ui_print "[INFO] Module files removed from system"
ui_print "[INFO] Helper script removed from /sdcard"
ui_print "[INFO] Your backups are preserved"
ui_print ""
ui_print "Thank you for using RESCUE!"
ui_print "Made with ❤️ by GhulamQadar"
ui_print "================================"