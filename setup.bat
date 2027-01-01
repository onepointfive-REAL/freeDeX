@echo off
setlocal
cd /d "%~dp0"

title freeDeX - Setup

:menu
cls
echo.
echo freeDeX - Configure Android for Desktop Mode/DeX
echo All commands reboot except for exit.
echo.
echo 1. Enable desktop mode settings
echo 2. Delete desktop mode settings
echo 3. Exit
echo.

set "selection="
set /p "selection=Selection: "

if "%selection%"=="1" goto enable
if "%selection%"=="2" goto delete
if "%selection%"=="3" exit /b 0

echo.
echo Invalid selection!
pause
goto menu

:connect
if not exist "adb.exe" (
    echo ERROR: adb.exe not found!
    pause
    exit /b 1
)

echo.
echo Waiting for device...
adb wait-for-device

adb get-state >nul 2>&1
if errorlevel 1 (
    echo ERROR: Device is not ready or authorized!
    pause
    exit /b 1
)
echo.
echo Device connected!
echo.
exit /b 0

:enable
call :connect
if errorlevel 1 exit /b 1

echo [1/4] Enabling freeform windows...
set "FAILED_SETTING=enable_freeform_support"
adb shell settings put global enable_freeform_support 1
if errorlevel 1 goto failed

echo [2/4] Enabling desktop mode on external displays...
set "FAILED_SETTING=force_desktop_mode_on_external_displays"
adb shell settings put global force_desktop_mode_on_external_displays 1
if errorlevel 1 goto failed

echo [3/4] Enabling resizable activities...
set "FAILED_SETTING=force_resizable_activities"
adb shell settings put global force_resizable_activities 1
if errorlevel 1 goto failed

echo [4/4] Enabling multi-window for non-resizable apps...
set "FAILED_SETTING=enable_non_resizable_multi_window"
adb shell settings put global enable_non_resizable_multi_window 1
if errorlevel 1 goto failed

goto success

:delete
call :connect
if errorlevel 1 exit /b 1

echo [1/4] Deleting freeform windows setting...
set "FAILED_SETTING=enable_freeform_support"
adb shell settings delete global enable_freeform_support
if errorlevel 1 goto failed

echo [2/4] Deleting desktop mode setting...
set "FAILED_SETTING=force_desktop_mode_on_external_displays"
adb shell settings delete global force_desktop_mode_on_external_displays
if errorlevel 1 goto failed

echo [3/4] Deleting resizable activities setting...
set "FAILED_SETTING=force_resizable_activities"
adb shell settings delete global force_resizable_activities
if errorlevel 1 goto failed

echo [4/4] Deleting non-resizable multi-window setting...
set "FAILED_SETTING=enable_non_resizable_multi_window"
adb shell settings delete global enable_non_resizable_multi_window
if errorlevel 1 goto failed

goto success

:success
echo.
echo All operations completed successfully!
echo.
echo Rebooting device...
adb reboot

if errorlevel 1 (
    echo ERROR: Failed to send reboot command!
    pause
    exit /b 1
)

echo Reboot command sent!
goto exit

:failed
echo.
echo ERROR: Failed to process setting:
echo %FAILED_SETTING%
echo.
echo Reboot cancelled.
pause
exit /b 1

:exit
