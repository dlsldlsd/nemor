# NEMOR 0.1 (beta) ⚡

Custom firmware for **M5StickC Plus 2** by **idkpunh** & **deepseek**.

Mascot: **electric ray** ⚡

![Version](https://img.shields.io/badge/version-0.1%20(beta)-00ff88)
![Platform](https://img.shields.io/badge/platform-M5StickC%20Plus%202-blue)
![License](https://img.shields.io/badge/license-MIT-green)

---

## ✨ Features

- 📶 **Wi-Fi Scanner** — scans nearby 2.4 GHz networks, shows SSID, RSSI and channel
- 🌡 **CPU Temp** — ESP32 core temperature, battery level and voltage
- 🔋 **Device Info** — battery, voltage, CPU temp, free RAM, uptime, AP status, IP
- 🐍 **Snake Game** — classic snake on the built-in screen
- 📡 **IR Blaster** — TV-B-Gone style infrared blaster (NEC codes)
- 🌐 **Web Server** — built-in AP mode web interface
- ℹ️ **About** — firmware info and changelog
- 🎨 **Electric ray mascot** — on boot splash and web page

---

## 📦 Installation

### 🌐 Web Installer (recommended)

1. Open **https://dlsldlsd.github.io/nemor/** in **Chrome** or **Edge** (desktop).
2. Connect your **M5StickC Plus 2** via USB.
3. Click **⚡ Install NEMOR**.
4. Select the serial port and wait for the install to finish.

> WebSerial is required — Firefox and Safari are not supported.

### 🐧 Linux / macOS (terminal)

```bash
curl -fsSL https://dlsldlsd.github.io/nemor/install.sh | bash
```

### 🪟 Windows (PowerShell)

```bash
iwr -useb https://dlsldlsd.github.io/nemor/install.ps1 | iex
```

## 🎮 Controls

| Button | Physical | Action |
|:---:|:---|:---|
| **UP** | top front button | Move up / previous |
| **DOWN** | side button | Move down / next |
| **OK** | M5 (logo) button | Open / Back / Exit |

### Inside sections

| Section | UP / DOWN | OK |
|:---|:---|:---|
| **Wi-Fi Scanner** | switch pages | back |
| **CPU Temp** | — | back |
| **Snake** | turn left / right | exit |
| **IR Blaster** | blast | back |
| **Device Info** | — | back |
| **About** | — | back |
| **Web Server** | — | back (reboots board) |

---

## 🌐 Web Server

The board creates its own Wi-Fi access point:

> **SSID:** `NEMOR`  
> **Password:** `12345678`  
> **URL:** http://192.168.4.1:8080

Connect any device to **NEMOR** and open the URL in a browser.

### Web page shows

| 📊 Data | 🎛 Controls |
|:---|:---|
| Battery level | Snake start |
| CPU temperature (real-time chart) | Screen colors |
| Free RAM | Melodies |
| IP address | — |

---

## 🧠 Technical details

| Property | Value |
|:---|:---|
| **Chip** | ESP32-PICO-V3-02 |
| **Flash** | 8 MB |
| **Firmware size** | 8,388,608 bytes (full dump) |
| **Firmware type** | MicroPython (UIFlow2) |
| **Web server** | `easysocket` (EasyTCPServer) |
| **Port** | `8080` |
| **Wi-Fi mode** | AP (access point) |
| **Mascot** | Electric ray ⚡ |

---

## 📝 Changelog

### 🟢 0.1 (beta) — current

**🐛 Fixed**

- Fixed text bug in About screen (letter **"R"** was clipped)
- Fixed hint text overlapping the **"Web Server"** menu item
- Renamed **"AP Web Server"** → **"Web Server"**
- Fixed screen flickering in **WiFi Scanner**, **CPU Temp** and **Device Info**
- Fixed clipped **"C"** in CPU Temp value
- Made battery and voltage values larger and easier to read
- Battery level now shown on the main menu

**✨ Added**

- Electric ray mascot (ASCII art on boot splash)
- Changelog screen in **About**
- Mascot on the web page

**🔼 Changed**

- Version bumped to **0.1 (beta)**

---

### ⚪ 0.0v (beta) — initial release

- Wi-Fi Scanner
- CPU Temp
- Snake Game
- IR Blaster
- Device Info
- About
- AP Web Server
