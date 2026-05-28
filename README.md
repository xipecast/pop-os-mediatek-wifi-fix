# Pop!_OS MediaTek MT7921 / RZ608 Wi-Fi Fix

This repository provides a permanent fix for the common "vanishing Wi-Fi" issue with MediaTek MT7921 (RZ608) cards on Pop!_OS and other Linux distributions using modern kernels (6.x+).

## The Problem
MediaTek MT7921 cards frequently "forget" how to scan for networks or completely disappear from the system after the card enters a PCIe deep sleep state (ASPM). Once in this state, the driver often fails to wake the hardware, leading to intermittent connection drops or an empty Wi-Fi list.

## The Solution
This fix applies three layers of protection:
1. **Disables ASPM:** Prevents the PCIe bus from putting the card into the problematic low-power states.
2. **Disables Wi-Fi Power Management:** Forces the card to stay active at the driver and NetworkManager levels.
3. **iwd Backend:** Switches NetworkManager to the more modern `iwd` daemon, which handles MediaTek 6E cards more reliably than `wpa_supplicant`.
4. **Emergency Reset Script:** Provides a `fix-wifi` command to perform a bus-level hardware reset without rebooting.

## Installation

```bash
git clone https://github.com/YOUR_USERNAME/pop-os-mediatek-wifi-fix.git
cd pop-os-mediatek-wifi-fix
sudo ./install.sh
```

## Usage
If your Wi-Fi ever hangs or disappears, simply run:
```bash
fix-wifi
```

## License
MIT
