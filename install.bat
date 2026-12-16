@echo off
rem Installs FrameWarp into FiveM through OptiScaler. Run it from the folder holding FrameWarp.asi.
setlocal
cd /d "%~dp0"
set "P=%LOCALAPPDATA%\FiveM\FiveM.app\plugins"
if not exist "%P%\OptiScaler.ini" (echo OptiScaler.ini was not found in "%P%". Install OptiScaler in FiveM first. & pause & exit /b 1)
if not exist FrameWarp.asi (echo FrameWarp.asi must be next to install.bat. & pause & exit /b 1)
if not exist "%P%\plugins" mkdir "%P%\plugins"
copy /y FrameWarp.asi "%P%\plugins\" >nul || (echo Copy failed. Close FiveM and try again. & pause & exit /b 1)
if not exist "%P%\plugins\FrameWarp.ini" copy /y FrameWarp.ini "%P%\plugins\" >nul
if exist nvngx_latewarp.dll (copy /y nvngx_latewarp.dll "%P%\plugins\" >nul) else if not exist "%P%\plugins\nvngx_latewarp.dll" echo WARNING: put nvngx_latewarp.dll in "%P%\plugins" yourself.
copy /y "%P%\OptiScaler.ini" "%P%\OptiScaler.ini.bak" >nul
powershell -NoProfile -Command "$f=Join-Path $env:P 'OptiScaler.ini'; $t=Get-Content -Raw $f; if ($t -notmatch '(?m)^LoadAsiPlugins=') { Write-Host 'WARNING: no LoadAsiPlugins line in OptiScaler.ini, add LoadAsiPlugins=true under [Plugins]'; exit }; Set-Content -NoNewline $f ($t -replace '(?m)^LoadAsiPlugins=[^\r\n]*','LoadAsiPlugins=true')"
echo.
echo Installed to "%P%\plugins". Backup: OptiScaler.ini.bak
pause
