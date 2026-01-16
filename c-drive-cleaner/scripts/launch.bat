@echo off
:: Silas Protocol Internal Launcher
:: Location: .trae/skills/c-drive-cleaner/scripts/launch.bat

cd /d "%~dp0"
title Silas Protocol V11.2 (Active)
color 0b

echo [Silas] Target Locked: clean_c_drive.ps1
echo [Silas] Elevating privileges...

:: Use PowerShell to launch the script with Admin rights and Keep Window Open
powershell.exe -Command "Start-Process powershell -ArgumentList '-NoExit -NoProfile -ExecutionPolicy Bypass -File \"%~dp0clean_c_drive.ps1\"' -Verb RunAs"

exit
