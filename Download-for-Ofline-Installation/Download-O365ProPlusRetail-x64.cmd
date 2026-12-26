@echo off
setlocal enableextensions

if not exist "C:\OfficeSetup" (
  mkdir "C:\OfficeSetup"
  if errorlevel 1 (
    echo Failed to create C:\OfficeSetup.
    pause
    exit /b 1
  )
)

cd /d "C:\OfficeSetup"

echo Downloading Office Deployment Tool setup.exe...
curl.exe -fsSL -o "C:\OfficeSetup\setup.exe" "https://officecdn.microsoft.com/pr/wsus/setup.exe"
if errorlevel 1 (
  echo Failed to download setup.exe. Check your internet connection.
  pause
  exit /b 1
)

> "C:\OfficeSetup\O365ProPlusRetail.xml" (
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

echo Downloading Microsoft 365 Apps installation files. This may take a while...
"C:\OfficeSetup\setup.exe" /download "C:\OfficeSetup\O365ProPlusRetail.xml"
if errorlevel 1 (
  echo Office download failed.
  pause
  exit /b 1
)

> "C:\OfficeSetup\Install-O365ProPlusRetail.cmd" (
  echo @echo off
  echo setlocal
  echo cd /d "%%~dp0"
  echo if not exist "%%~dp0Office\Data" ^(
  echo   echo Office installation files are missing.
  echo   pause
  echo   exit /b 1
  echo ^)
  echo echo Installing Microsoft 365 Apps for enterprise x64 from local media...
  echo "%%~dp0setup.exe" /configure "%%~dp0O365ProPlusRetail.xml"
  echo set "RC=%%ERRORLEVEL%%"
  echo echo Office setup exit code: %%RC%%
  echo if not "%%RC%%"=="0" echo Review Office setup logs if installation failed.
  echo pause
  echo exit /b %%RC%%
)

> "C:\OfficeSetup\README.txt" (
  echo Microsoft 365 Apps for enterprise ^(O365ProPlusRetail^), 64-bit.
  echo Run Install-O365ProPlusRetail.cmd as administrator.
  echo Installation files are local; no internet download is intended during setup.
  echo Updates are enabled in O365ProPlusRetail.xml unless you change them before installing.
  echo Existing Office installations will be removed.
  echo Use Ohook_Activation_AIO.cmd to activation.
)

curl.exe -fsSL -o Ohook_Activation_AIO.cmd https://git.activated.win/Microsoft-Activation-Scripts/plain/MAS/Separate-Files-Version/Activators/Ohook_Activation_AIO.cmd
echo to install O365ProPlusRetail read C:\OfficeSetup\README.txt...
echo copy or move C:\OfficeSetup to another partition
pause
exit /b 0