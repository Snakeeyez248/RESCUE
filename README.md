# 🛡️ RESCUE

> **Recovery Engine for Saving Critical User Elements**

<p align="center">
  <img src="https://img.shields.io/badge/license-WTFPL-green?style=for-the-badge" alt="License">
  <img src="https://img.shields.io/badge/platform-Android-orange?style=for-the-badge" alt="Platform">
  <img src="https://img.shields.io/badge/TWRP-Compatible-red?style=for-the-badge" alt="TWRP">
</p>

<p align="center">
  <strong>A powerful TWRP backup tool compatible with Android-DataBackup</strong><br>
  Backup your app data from TWRP recovery before flashing a new ROM
</p>

---

## 🌟 Features

| Feature | Description |
|---------|-------------|
| 📦 **Complete Backup** | APK, Data, User, User_DE, OBB, Media (all 6 elements) |
| 🔄 **ADB Compatible** | Restore using Android-DataBackup app |
| 🎯 **Smart Filtering** | Auto-exclude Google, MIUI, Xiaomi system apps |
| 📊 **Size Estimation** | Know backup size before starting |
| 💾 **Space Check** | Prevents failed backups with storage validation |
| 🔧 **Dual Mode** | Works as module OR portable (no installation) |
| 📱 **TWRP Optimized** | Clean interface with progress tracking |
| ✅ **Strict Validation** | No accidental data loss with y/n only input |
| 📚 **Auto-Include** | Bundles DataBackup.apk + restore guide |

---

## 📥 Installation

### 🔷 Option 1: KernelSU/Magisk Module (Recommended)

1. Download `rescue-v1.0.zip` from [Releases](https://github.com/Snakeeyez248/RESCUE/releases)
2. Open KernelSU/Magisk app
3. Flash the ZIP file
4. Reboot to TWRP recovery
5. Run: /sdcard/help

### 🔷 Option 2: Portable (No Root Required)

1. Download and extract the RESCUE folder
2. Copy 
escue folder to /sdcard/
3. Copy /sdcard/rescue/help to /sdcard/help
4. Reboot to TWRP
5. Run: /sdcard/help

---

## 🚀 Usage Guide

### In TWRP Recovery:

`ash
# Method 1: Using helper (Recommended)
/sdcard/help

# Method 2: Direct execution
cd /sdcard/rescue
./rescue
`

#### Step-by-Step Process

1. Boot to TWRP.
2. Decrypt /data (enter PIN/Pattern when prompted).
3. Open Terminal (Advanced → Terminal).
4. Run the script using one of the methods above.
5. Follow prompts:
   - Change backup directory? y/n
   - Exclude system apps? y/n
   - Estimate backup size? y/n
   - Proceed with backup? y/n

---

## 📁 Backup Structure

`
/sdcard/DataBackup/
├── apps/
│   ├── com.whatsapp/
│   │   └── user_0/
│   │       ├── apk.tar
│   │       ├── data.tar
│   │       ├── user.tar
│   │       ├── user_de.tar
│   │       ├── obb.tar
│   │       ├── media.tar
│   │       └── package_restore_config.json
│   └── ...
├── DataBackup.apk
├── Restore-Guide.txt
└── .nomedia
`

---

## 🔄 Restore Process

1. Flash your new ROM (wipes /data).
2. Setup Android (initial).
3. Root device (Magisk/KernelSU).
4. Install Android-DataBackup:
   - Use APK from backup folder OR download from GitHub.
5. Open Android-DataBackup, grant root.
6. Set backup location to your folder.
7. Scan → Select apps → Restore.
8. Wait (10–20 min depending on size).

---

## 🛠️ Files Explained

- 
escue: Main backup script (brains)
- exclude: System app filter list (customizable)
- help: TWRP helper launcher
- module.prop: Module metadata (Magisk/KernelSU)
- customize.sh: Installation script
- DataBackup.apk: Android-DataBackup app (restore)
- Restore-Guide.txt: Restore instructions

---

## ⚙️ Customization

### Edit Exclude List

`ash
nano /sdcard/rescue/exclude
`

Adjust package cases:

- Remove Google app exclude lines to include them
- Add custom package names to exclude

---

## 📋 Requirements

To Run:

- TWRP (or compatible recovery)
- Decrypted /data
- Storage space (≥ 1.5x data size)
- Root for module install (portable optional)

To Restore:

- Android-DataBackup app
- Root access
- Same Android version recommended

### Warnings

- ⚠️ Excluding system apps may lose system app data
- ⚠️ Backup time varies by app count and size
- ⚠️ Verify backups
- ⚠️ Copy backup to PC before flashing

### Tips

- 💡 Skip size estimation if urgent
- 💡 Exclude system apps to reduce size
- 💡 Use external SD for large backups
- 💡 Keep multiple backups

---

## 🐞 Troubleshooting

- Permission denied:
  - Ensure TWRP terminal has storage permissions
- Invalid choice:
  - Use y or 
 only
- Backup stuck:
  - Wait
  - Check free storage
  - Check log: cat /tmp/rescue-log.txt

---

## 🤝 Contributing

Contributions welcome:

1. Fork repo
2. Create branch
3. Make changes
4. Submit PR

- Bug reports
- Features
- Docs
- Code fixes

Credits:
- Author: GhulamQadar (Snakeeyez248)
- Inspiration: Android-DataBackup by XayahSuSuSu
- Helpers: TWRP, KernelSU, Magisk teams

---

## ⭐ Support

If RESCUE helps you:
- Star repo
- Share with friends
- Leave feedback

Made with ❤️ by GhulamQadar

> "Because losing data should never be an option."
