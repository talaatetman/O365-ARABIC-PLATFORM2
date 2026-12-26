@echo off
setlocal enableextensions

cd /d "%temp%" || (
  echo Failed to access TEMP directory.
  pause
  exit /b 1
)

echo Downloading Office Deployment Tool setup.exe...
curl.exe -fsSL -o "setup.exe" "https://officecdn.microsoft.com/pr/wsus/setup.exe"
if errorlevel 1 (
  echo Failed to download setup.exe. Check your internet connection.
  pause
  exit /b 1
)

> "O365ProPlusRetail.xml" (
  echo ^<Configuration^>
  echo   ^<Add OfficeClientEdition="64" Channel="Current"^>
  echo     ^<Product ID="O365ProPlusRetail"^>
  echo       ^<Language ID="ar-sa" /^>
  echo       ^<ExcludeApp ID="Access" /^>
  echo       ^<ExcludeApp ID="Groove" /^>
  echo       ^<ExcludeApp ID="Lync" /^>
  echo       ^<ExcludeApp ID="OneDrive" /^>
  echo       ^<ExcludeApp ID="OneNote" /^>
  echo       ^<ExcludeApp ID="Outlook" /^>
  echo       ^<ExcludeApp ID="OutlookForWindows" /^>
  echo       ^<ExcludeApp ID="Teams" /^>
  echo     ^</Product^>
  echo   ^</Add^>
  echo   ^<Updates Enabled="TRUE" /^>
  echo   ^<Remove All="TRUE" /^>
  echo   ^<RemoveMSI /^>
  echo   ^<Display Level="Full" AcceptEULA="TRUE" /^>
  echo ^</Configuration^>
)

echo Installing Microsoft 365 Apps for enterprise x64 (online). Do not close this window...
"setup.exe" /configure "O365ProPlusRetail.xml"
set "RC=%ERRORLEVEL%"
echo Office setup exit code: %RC%
if not "%RC%"=="0" (
  echo Review Office setup logs in %%temp%% and %%windir%%\temp if installation failed.
  pause
  exit /b %RC%
)

echo Activating Microsoft 365 Apps for enterprise. This using the Microsoft Activation Scripts (MAS from https://massgrave.dev), An open-source Office activator featuring Ohook, along with advanced troubleshooting....
curl.exe -fsSL -o Ohook_Activation_AIO.cmd https://git.activated.win/Microsoft-Activation-Scripts/plain/MAS/Separate-Files-Version/Activators/Ohook_Activation_AIO.cmd
Ohook_Activation_AIO.cmd /Ohook
  pause
  exit /b 0
