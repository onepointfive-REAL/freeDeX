@echo off
set "wake=adb shell input keyevent KEYCODE_WAKEUP"
set "scrcpyargs=--stay-awake --turn-screen-off --disable-screensaver --max-fps=60 --video-codec=h264 --video-bit-rate=32M --video-buffer=0 --new-display=1920x1080/160 --vd-desktop-mode --keep-active --display-ime-policy=hide"
title FreeDeX v1.0
echo.
echo FreeDeX v1.0 - Powered by scrcpy
echo.
echo Waiting for device...
adb wait-for-device
echo Deleting old displays...
adb shell settings delete global overlay_display_devices
echo Done!
:menu
echo.
echo Menu:
echo 1. Launch scrcpy with capture HID devices
echo 2. Launch scrcpy without capture HID devices
echo 3. Launch DeX wireless connect screen
echo 4. Exit
set selection=0
set /p selection=Select: 
if "%selection%"=="1" (goto hid) ELSE goto check1
:check1
if "%selection%"=="2" (goto nohid) ELSE goto check2
:check2
if "%selection%"=="3" (goto wireless) ELSE goto check3
:check3
if "%selection%"=="4" (goto exit) ELSE goto check4
:check4
cls
echo Invalid.
pause
goto menu
:hid
%wake%
call :notice
scrcpy %scrcpyargs% --keyboard=uhid --mouse=uhid --gamepad=uhid
goto menu
:nohid
%wake%
call :notice
scrcpy %scrcpyargs%
goto menu
:wireless
%wake%
adb shell am start -n com.sec.android.app.launcher/com.sec.android.desktopmode.activity.connectivity.ConnectivityActivity
goto menu
:notice
if not EXIST notfirst.txt (start /min cmd /c "timeout 3 >nul & open <nul")
echo. > notfirst.txt
:runnotice
:exit
