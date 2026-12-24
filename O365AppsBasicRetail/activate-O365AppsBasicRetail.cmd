cd /d "%~dp0"
mklink "%ProgramFiles%\Microsoft Office\root\vfs\System\sppcs.dll" "%windir%\System32\sppc.dll"
copy /y sppc64 "%ProgramFiles%\Microsoft Office\root\vfs\System\sppc.dll"
reg add HKCU\Software\Microsoft\Office\16.0\Common\Licensing\Resiliency /v "TimeOfLastHeartbeatFailure" /t REG_SZ /d "2040-01-01T00:00:00Z" /f
slmgr /ipk 3HYJN-9KG99-F8VG9-V3DT8-JFMHV
pause