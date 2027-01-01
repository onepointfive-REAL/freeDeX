@echo off

cd /d "%~dp0"

set "wake=adb shell input keyevent KEYCODE_WAKEUP"
set "extras=--no-terminal-title --always-on-top --disable-screensaver --no-mipmaps"
set "scrcpyargs=--stay-awake --turn-screen-off --keep-active --max-fps=60 --video-codec=h264 --video-bit-rate=32M --video-buffer=0 %extras%"

title freeDeX v1.1
echo.
echo freeDeX v1.1 - Powered by scrcpy
echo.
echo Waiting for device...
adb wait-for-device

for /f %%A in ('adb shell getprop ro.build.version.sdk') do set "ANDROID_SDK=%%A"

if not defined ANDROID_SDK (
    echo Failed to detect Android SDK version!
    pause
    exit /b 1
)

if %ANDROID_SDK% GEQ 37 (
    set "scrcpyargs=%scrcpyargs% --vd-desktop-mode"
)

if %ANDROID_SDK% GEQ 30 (
    set "scrcpyargs=%scrcpyargs% --require-audio"
)

if %ANDROID_SDK% GEQ 29 (
    set "scrcpyargs=%scrcpyargs% --display-ime-policy=hide --new-display=1600x900/160"
)

echo Deleting old displays...
adb shell settings delete global overlay_display_devices
echo Done!
:menu
echo.
echo Menu:
if %ANDROID_SDK% GEQ 28 (
    echo 1. Launch scrcpy with capture HID devices
) else (
    echo 1. Launch scrcpy with capture HID devices ^(device is lower than android 9, so disabled^)
)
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
if %ANDROID_SDK% GEQ 28 (
    %wake%
    call :notice
    scrcpy %scrcpyargs% --keyboard=uhid --mouse=uhid --gamepad=uhid
    goto menu
) else (
    cls
    echo.
    echo Old android version...
    echo.
    pause
    goto menu
)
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
if not EXIST notfirst.txt (start /min cmd /c "timeout 5 >nul & opennotice.bat <nul")
echo. > notfirst.txt
:exit
