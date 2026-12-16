@echo off
setlocal
where winget >nul 2>nul || (echo winget is required. Install App Installer from Microsoft Store.& exit /b 2)
echo Installing Node.js LTS, Python 3.11, FFmpeg and Google Chrome...
winget install --id OpenJS.NodeJS.LTS --exact --accept-package-agreements --accept-source-agreements
winget install --id Python.Python.3.11 --exact --accept-package-agreements --accept-source-agreements
winget install --id Gyan.FFmpeg.Shared --exact --accept-package-agreements --accept-source-agreements
winget install --id Google.Chrome --exact --accept-package-agreements --accept-source-agreements
echo Reopen Git Bash, then run: bash scripts/setup.sh
