@echo off
setlocal
cd /d "%~dp0"

echo. > "notfirst.txt"

adb wait-for-device

powershell -NoProfile -Command "$adb = Join-Path (Get-Location) 'adb.exe'; $dump = (& $adb shell dumpsys display) -join [char]10; $m = [regex]::Match($dump, 'DisplayInfo\{\x22scrcpy[^\x22]*\x22, displayId (\d+)'); if (-not $m.Success) { Write-Host 'scrcpy display not found!'; exit 1 }; $id = $m.Groups[1].Value; Write-Host ('Found scrcpy display: ' + $id); $s = Get-Content -Raw -LiteralPath '%~f0'; $html = (($s -split '(?ms)^:HTMLSTART\r?\n',2)[1] -split '(?m)^:HTMLEND\s*$',2)[0].Trim(); $q = [string][char]39; $url = $q + 'data:text/html,' + [uri]::EscapeDataString($html).Replace($q, [uri]::HexEscape([char]39)) + $q; & $adb shell am start --display $id -a android.intent.action.VIEW -t text/html -n com.android.htmlviewer/.HTMLViewerActivity -d $url"

pause
exit /b

:HTMLSTART
<html>
<head>
<title>FreeDeX</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<style>
body { font-family: Arial; text-align: center; background: #202020; color: white; padding: 30px; }
h1 { color: #64b5f6; }
p { font-size: 20px; }
.notice { background: #383838; padding: 20px; border-radius: 12px; margin-top: 25px; }
.welcome { background: #26384a; padding: 20px; border-radius: 12px; margin-bottom: 25px; }
</style>
</head>
<body>
<h1>FreeDeX</h1>
<div class="welcome">
<h2>Welcome to FreeDeX!</h2>
<p>This is your first time opening FreeDeX.</p>
<p>This welcome message will not appear the next time you launch it.</p>
</div>
<div class="notice">
<h2>Known Limitation</h2>
<p>The multitasker and taskbar do not currently display running apps.</p>
<p>Apps can still be open and running even when they aren't shown there.</p>
</div>
</body>
</html>
:HTMLEND
