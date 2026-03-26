```
 ████████╗██████╗  █████╗  ██████╗██╗  ██╗███████╗██████╗
    ██╔══╝██╔══██╗██╔══██╗██╔════╝██║ ██╔╝██╔════╝██╔══██╗
    ██║   ██████╔╝███████║██║     █████╔╝ █████╗  ██████╔╝
    ██║   ██╔══██╗██╔══██║██║     ██╔═██╗ ██╔══╝  ██╔══██╗
    ██║   ██║  ██║██║  ██║╚██████╗██║  ██╗███████╗██║  ██║
    ╚═╝   ╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝
              [ TERMUX LOCATION TRACKER ]
```

![Platform](https://img.shields.io/badge/platform-Termux-black?style=flat-square&logo=android)
![Shell](https://img.shields.io/badge/shell-bash-green?style=flat-square)
![License](https://img.shields.io/badge/license-MIT-red?style=flat-square)

> Send your own GPS location, battery status, and timestamp to your phone number via SMS — straight from Termux.

---

## ⚡ Features

- 📍 GPS / Network location → Google Maps link
- 🔋 Battery percentage + charging status
- 🕐 Current date, time & timezone
- 📲 Sends all info as SMS to your own number
- 💀 Hacker-style terminal UI

---

## 📦 Requirements

- Android phone with [Termux](https://f-droid.org/packages/com.termux/) (from F-Droid)
- [Termux:API](https://f-droid.org/packages/com.termux.api/) app installed
- Permissions: **Location**, **SMS**, **Phone**

---

## 🚀 Quick Start

```bash
# 1. Clone the repo
git clone https://github.com/youruser/termux-tracker
cd termux-tracker

# 2. Run setup (installs termux-api, python3)
bash setup.sh

# 3. Run tracker
bash tracker.sh
```

---

## 📲 SMS Output Example

```
[TRACKER REPORT]
Time   : 2025-07-15 14:32:10 PST
Battery: 87% (CHARGING)
Coords : 14.5995, 120.9842
Maps   : https://maps.google.com/?q=14.5995,120.9842
```

---

## ⚠️ Permissions Setup

1. Install **Termux** and **Termux:API** from F-Droid (NOT Play Store)
2. Go to Android Settings → Apps → Termux → Permissions
3. Enable: **Location**, **SMS**
4. Open the **Termux:API** app once to activate it

---

## 📁 Files

| File | Description |
|------|-------------|
| `tracker.sh` | Main tracker script |
| `setup.sh` | Dependency installer |

---

## 📜 License

MIT — Use responsibly. Only track yourself or with explicit consent.

---

> *"The quieter you become, the more you are able to hear."*
