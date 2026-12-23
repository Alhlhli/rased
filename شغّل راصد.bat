@echo off
rem Starts Rased, the recitation timing tool, on this computer only, in Chrome or Edge. Nothing to install (start.ps1).
rem Close this window to stop it. ASCII only, and CRLF line ends: cmd misreads this file otherwise.
rem Source, latest version and licence: https://github.com/ashamsITQAN/rased
title Rased
chcp 65001 >nul
if not exist "%~dp0start.ps1" (
  echo start.ps1 is not beside this file.
  echo Copy the whole Rased folder. If it is a ZIP: right click, Extract All, then run this file from the new folder.
  pause
  exit /b 1
)
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "%~dp0start.ps1" %*
if errorlevel 1 pause
