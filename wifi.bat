@echo off
REM =================================================
REM  WiFi Password Extractor
REM  Lists saved WiFi networks and their passwords
REM =========== coded by Alpha-2297 =================

REM Open a block so all output below can be redirected together
(
    REM Get the list of saved WiFi profiles, filter to just the name lines
    for /f "tokens=2 delims=:" %%a in ('netsh wlan show profiles ^| findstr /c:"All User Profile"') do (
        
        REM Trim the leading space from the network name
        for /f "tokens=* delims= " %%b in ("%%a") do (
            
            REM Print a blank line, then the network name
            echo.
            echo %%b
            
            REM Show that network's saved password, filtered to just the password line
            netsh wlan show profile name="%%b" key=clear | findstr /c:"Key Content"
        )
    )
) >> "%~dp0wifi_passwords.txt" 