# This is my hyprland wiki

# Login Managers
SDDM


# Having multiple Monitors
type 'hyprctl monitors'



# Theming in Hyprland (GTK3/4)
- set in configs: env = GTK_THEME,Rose-Pine
- use nwm-look for theming
- search in pling, download file, unzip it and store it in ~/.themes/

# Theming in KDE-Plasma (QT)
- install kvantum: sudo pacman -S kvantum
- setze Umgebungsvariablen in hyprland.conf: env = QT_QPA_PLATFORMTHEME,qt5ct; ODER direkt für Kvantum:
env = QT_STYLE_OVERRIDE,kvantum

## Cursor und Icons in nwg-look
exec-once = hyprctl setcursor [Name-deines-Cursors] [Größe]


# eduroam
I have installed the python script.
On KDE: The Fix: Select "Don't ask again" or ensure the CA certificate is pointing to the system trust store: /etc/ssl/certs/ca-certificates.crt.
B. The Password/Keyring Issue
If the connection keeps spinning or re-asking for your password:

The Cause: The script might have saved the password in a way that your keyring (kwallet for KDE or gnome-keyring for Hyprland) isn't unlocking.

The Fix: Open your connection settings, find the eduroam profile, and ensure "Store password for all users (not encrypted)" is selected if you don't want to deal with keyring prompts, or ensure your wallet is open.
On hyprland I have to do this as soon as I have access to eduroam as well: nmcli device wifi connect eduroam
check which backend Netw.Man. is using: systemctl status NetworkManager
3. Verification
Once connected, verify your routing:

Bash
ip addr show  # Look for an IP in the 10.x.x.x or 131.x.x.x range
ping -c 3 tum.de
One last tip: If it fails to connect, check the real-time logs to see exactly why (usually a "MSCHAPV2" failure if the password/ID is wrong):

Bash
journalctl -u NetworkManager -f
