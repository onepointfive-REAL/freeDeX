@echo off
rem For the stubborn full screen apps.
rem
rem Run while the scrcpy desktop window is open. Ctrl+C stops it.
setlocal enabledelayedexpansion
cd /d "%~dp0"

set "D="
for /f "tokens=2 delims== " %%a in ('scrcpy.exe --list-displays 2^>^&1 ^| findstr /c:"virtual"') do set "D=%%a"
if not defined D (
  echo No scrcpy display found. Start scrcpy with --new-display first.
  pause
  exit /b 1
)
echo Watching display %D%
set "LIST=%TEMP%\windowize_stack.txt"

:loop
adb shell am stack list > "%LIST%"
for /f "tokens=1 delims==" %%v in ('set SEEN_ 2^>nul') do set "%%v="
set ON=0
set FULL=0

for /f "usebackq delims=" %%L in ("%LIST%") do (
  set "ROW=%%L"
  for /f "tokens=1,3,7 delims==:/ " %%a in ("%%L") do (
    if "%%a"=="RootTask" (
      set ON=0
      set FULL=0
      for /f "tokens=1,7 delims== " %%x in ("%%L") do if "%%y"=="%D%" set ON=1
    )
    set ROW| findstr /c:"mWindowingMode=fullscreen" >nul && set FULL=1
    if "%%a"=="taskId" if !ON!==1 (
      set "APP=%%b"
      set "SEEN_%%b=1"
      if !FULL!==1 if not defined DONE_%%b (
        set ROW| findstr /c:"visible=true" >nul && (
          set APP| findstr /i "launcher systemui desktop dex" >nul || (
            set "DONE_%%b=1"
            call :reopen %%b
          )
        )
      )
    )
  )
)

rem Forget closed apps so they get handled again next time
for /f "tokens=1 delims==" %%v in ('set DONE_ 2^>nul') do (
  set "NAME=%%v"
  set "NAME=!NAME:~5!"
  for %%n in ("!NAME!") do if not defined SEEN_%%~n set "%%v="
)

goto loop

:reopen
rem Look up the launch activity first, so an app is never closed if it cannot reopen
set "COMP="
for /f "delims=" %%c in ('adb shell cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.LAUNCHER %1 ^| findstr /c:"/"') do set "COMP=%%c"
if not defined COMP (
  echo Leaving %1 fullscreen, it has no launcher activity
  goto :eof
)
echo Reopening %1 in a window
adb shell am force-stop %1
rem Single quotes stop the phone's shell from mangling names that contain $
adb shell am start --display %D% --windowingMode 5 -a android.intent.action.MAIN -c android.intent.category.LAUNCHER -n '!COMP!' >nul
goto :eof
