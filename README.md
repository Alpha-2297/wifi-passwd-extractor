# WiFi Password Extractor (Windows Batch)

A simple `.bat` script that pulls saved WiFi network names and their passwords from Windows using `netsh`, and optionally saves the results to a text file.

## What it does

- Lists every WiFi network profile saved on the local machine
- Retrieves the stored password for each network using `netsh wlan show profile`
- Prints the results to the console, or saves them to `wifi_passwords.txt`

## Requirements

- Windows 7 or later
- Command Prompt (may require **Run as Administrator** depending on your Windows version/policy)

## Usage

1. Clone or download this repo
   ```
   git clone https://github.com/Alpha-2297/wifi-passwd-extractor.git
   cd wifi-passwd-extractor
   ```
2. Double-click `wifi.bat`, or run it from Command Prompt:

3. Output is saved to `wifi_passwords.txt` in the same folder as the script

## Screenshot
<video controls src="Screenshot.MOV" title="Title"></video>
## How it works

See [`wifi.bat`](./wifi.bat) for the full script and inline comments explaining each step.

---
## ⚠️ Security Notice

This script reveals saved WiFi passwords in **plain text**. Please use responsibly:

- Only run this on devices you own or have explicit permission to access
- The output file contains sensitive credentials — store it securely and delete it when no longer needed
- Do not commit `wifi_passwords.txt` or any real output to version control
- This tool is intended for personal use (e.g., recovering a forgotten password, migrating to a new router) — not for accessing networks or devices without authorization


---
<p align="center"> 
  ⭐ If you find this project useful, consider starring the repository!
  <br>
  🛡️ Stay Ethical. Stay Secure.
</p>