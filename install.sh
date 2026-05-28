#!/bin/bash
# Installer for MediaTek MT7921/RZ608 Wi-Fi Fixes

echo "--- Installing MediaTek Wi-Fi Fix ---"

# 1. Install the global 'fix-wifi' command
echo "[*] Installing fix-wifi command to /usr/local/bin..."
sudo cp fix-wifi /usr/local/bin/fix-wifi
sudo chmod +x /usr/local/bin/fix-wifi

# 2. Disable ASPM for the driver
echo "[*] Disabling PCIe ASPM for mt7921e..."
echo "options mt7921e disable_aspm=1" | sudo tee /etc/modprobe.d/mt7921e.conf

# 3. Create udev rule for power management
echo "[*] Creating udev rule to disable Wi-Fi power saving..."
echo 'ACTION=="add", SUBSYSTEM=="net", KERNEL=="wlan*", DRIVERS=="mt7921e", RUN+="/usr/sbin/iwconfig %k power off"' | sudo tee /etc/udev/rules.d/99-wifi-pwrsave.rules

# 4. Configure NetworkManager to use iwd (recommended for MediaTek)
echo "[*] Configuring NetworkManager to use iwd backend..."
sudo mkdir -p /etc/NetworkManager/conf.d/
echo -e "[device]\nwifi.backend=iwd" | sudo tee /etc/NetworkManager/conf.d/wifi-backend.conf

# 5. Global Power Save Disable
echo "[*] Disabling NetworkManager default power save..."
echo -e "[connection]\nwifi.powersave = 2" | sudo tee /etc/NetworkManager/conf.d/default-wifi-powersave-on.conf

echo "[*] Reloading udev and driver..."
sudo udevadm control --reload-rules
sudo udevadm trigger
sudo modprobe -r mt7921e && sudo modprobe mt7921e

echo ""
echo "[+] Installation complete!"
echo "[+] You can now use the command 'fix-wifi' anytime your Wi-Fi hangs."
echo "[!] A reboot is recommended to ensure all settings are active."
