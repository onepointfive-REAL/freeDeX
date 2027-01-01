@echo off

cd /d "%~dp0"

cls

set "wake=adb shell input keyevent KEYCODE_WAKEUP"
set "clientsideargs=--no-terminal-title --disable-screensaver --no-mipmaps"
set "scrcpyargs=--stay-awake --turn-screen-off --keep-active --max-fps=60 --video-codec=h264 --video-bit-rate=32M --video-buffer=0 %clientsideargs%"

title freeDeX v1.1
echo.
echo freeDeX v1.1 - Powered by scrcpy
echo.

if not exist "adb.exe" if not exist "scrcpy.exe" (
    echo ERROR: adb.exe and scrcpy.exe are both missing!
    echo Make sure freeDeX is inside the extracted scrcpy folder.
    pause
    exit /b 1
)

if not exist "adb.exe" (
    echo ERROR: adb.exe not found!
    echo Make sure freeDeX is inside the scrcpy folder.
    pause
    exit /b 1
)

if not exist "scrcpy.exe" (
    echo ERROR: scrcpy.exe not found!
    echo Make sure you have extracted scrcpy correctly.
    pause
    exit /b 1
)

if not exist "opennotice.bat" (
    echo WARNING: opennotice.bat not found!
    echo The welcome notice will not work.
    pause
    echo.
)

echo Waiting for device...
adb wait-for-device
adb get-state >nul 2>&1
if errorlevel 1 (
    echo.
    echo ERROR: ADB device is not ready or authorized!
    pause
    exit /b 1
)
echo.

for /f "tokens=*" %%A in ('adb shell getprop ro.product.brand') do set "DEVICE_BRAND=%%A"

if not defined DEVICE_BRAND (
    for /f "tokens=*" %%A in ('adb shell getprop ro.product.manufacturer') do set "DEVICE_BRAND=%%A"
)

if not defined DEVICE_BRAND set "DEVICE_BRAND=Unknown"

echo Device brand: %DEVICE_BRAND%

for /f %%A in ('adb shell getprop ro.build.version.sdk 2^>nul') do set "ANDROID_SDK=%%A"

if not defined ANDROID_SDK (
    echo ERROR: Failed to detect Android SDK version!
    pause
    exit /b 1
)

echo(%ANDROID_SDK%| findstr /r "^[0-9][0-9]*$" >nul
if errorlevel 1 (
    echo ERROR: Invalid Android SDK version: %ANDROID_SDK%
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

echo Device SDK: %ANDROID_SDK%

echo.
echo Done!

:menu
adb get-state >nul 2>&1
if errorlevel 1 (
    echo.
    echo ERROR: ADB device is not ready or authorized!
    echo.
    pause
    cls
    goto menu
)
echo.
echo Menu:
if %ANDROID_SDK% GEQ 28 (
    echo 1. Launch scrcpy with HID device capture
) else (
    echo 1. Launch scrcpy with HID device capture ^(connected device is lower than android 9, so disabled^)
)
echo 2. Launch scrcpy without HID device capture
if /i "%DEVICE_BRAND%"=="samsung" (
    echo 3. Launch DeX wireless connect screen
) else (
    echo 3. Launch DeX wireless connect screen ^(connected device is not Samsung, so disabled^)
)
echo 4. Exit
set "selection="
set /p selection=Selection: 
if "%selection%"=="1" (goto hid) ELSE goto check1
:check1
if "%selection%"=="2" (goto nohid) ELSE goto check2
:check2
if "%selection%"=="3" (goto wireless) ELSE goto check3
:check3
if "%selection%"=="4" (goto exit) ELSE goto check4
:check4
cls
echo.
echo Invalid.
pause
cls
goto menu

:hid
if %ANDROID_SDK% GEQ 28 (
    %wake%
    call :notice
    scrcpy.exe %scrcpyargs% --keyboard=uhid --mouse=uhid --gamepad=uhid
) else (
    cls
    echo.
    echo The connected device is running an older version of Android!
    echo.
    pause
    cls
)
goto menu

:nohid
%wake%
call :notice
scrcpy.exe %scrcpyargs%
goto menu

:wireless
if /i not "%DEVICE_BRAND%"=="samsung" (
    cls
    echo.
    echo The connected device is not a Samsung device!
    echo.
    pause
    cls
    goto menu
)

%wake%
adb shell am start -n com.sec.android.app.launcher/com.sec.android.desktopmode.activity.connectivity.ConnectivityActivity

if errorlevel 1 (
    echo ERROR: Could not launch the DeX wireless screen.
    pause
)
goto menu

:notice
if exist "opennotice.bat" if not exist "notfirst.txt" (
    start /min cmd /c "timeout 5 >nul & opennotice.bat <nul"
)
exit /b

:exit
