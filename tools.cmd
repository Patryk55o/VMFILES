@echo off
title VM Setup Downloader

cd /d "%~dp0"

set "SKIP_VMWARE="
set "SKIP_XDM="
set "SKIP_RUSTDESK="

:parse_args
if "%~1"=="" goto main
if /i "%~1"=="-w" goto windows_install
if /i "%~1"=="--windows-install" goto windows_install
if /i "%~1"=="-ac" goto activate
if /i "%~1"=="--activate" goto activate
if /i "%~1"=="--skip-vmware" set "SKIP_VMWARE=1"
if /i "%~1"=="--skip-xdm" set "SKIP_XDM=1"
if /i "%~1"=="--skip-rustdesk" set "SKIP_RUSTDESK=1"
shift
goto parse_args

:main
set "VMTOOLS_ISO=%~dp0VMware-tools-windows-13.1.10-25901045.iso"

if defined SKIP_VMWARE (
    echo Skipping VMware Tools stage.
) else (
    echo Downloading VMware Tools...
    call :download "https://packages.vmware.com/tools/releases/latest/windows/VMware-tools-windows-13.1.10-25901045.iso" "%VMTOOLS_ISO%"
    if errorlevel 1 goto error

    echo.
    echo Mounting VMware Tools ISO...

    powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; try { $p=$env:VMTOOLS_ISO; $img=Mount-DiskImage -ImagePath $p -PassThru; $img | Get-Disk | Get-Partition | Get-Volume | Select-Object DriveLetter,FileSystemLabel } catch { Write-Error $_; exit 1 }"

    if errorlevel 1 goto error

    echo.
    echo VMware Tools ISO mounted successfully!
)

if defined SKIP_XDM (
    echo Skipping XDM stage.
) else (
    echo.
    echo Downloading Xtreme Download Manager...

    call :download "https://github.com/subhra74/xdm/releases/download/9.0.8/xdm-9.0.8-x64.msi" "xdm-9.0.8-x64.msi"
    if errorlevel 1 goto error

    echo.
    echo Installing Xtreme Download Manager...

    msiexec.exe /i "xdm-9.0.8-x64.msi" /passive /norestart
)

if defined SKIP_RUSTDESK (
    echo Skipping RustDesk stage.
) else (
    echo.
    echo Downloading RustDesk 1.5.3 MSI...

    call :download "https://github.com/rustdesk/rustdesk/releases/download/1.5.3/rustdesk-1.5.3-x86_64.msi" "rustdesk-1.5.3-x86_64.msi"
    if errorlevel 1 goto error

    echo.
    echo Installing RustDesk...
    msiexec.exe /i "rustdesk-1.5.3-x86_64.msi" /passive /norestart
)

echo.
echo Downloads complete!
if not defined SKIP_VMWARE echo VMware Tools ISO is mounted.
if not defined SKIP_RUSTDESK echo RustDesk installation launched.
if not defined SKIP_XDM echo XDM installation launched.

pause
exit /b 0

:windows_install
echo.
echo ==========================================
echo          Windows Setup Downloader
echo ==========================================
echo.
echo 1. Windows 11 IoT Enterprise LTSC Eval
echo 2. Windows 10
echo 0. Cancel
echo.
choice /c 120 /n /m "Choose an option [1/2/0]: "
if errorlevel 3 goto windows_cancel
if errorlevel 2 goto windows10
goto windows11

:windows11
set "WINDOWS_ISO=%~dp0Windows-IoT-Enterprise-LTSC-Eval.iso"
set "WINDOWS_URL=https://cdn.server-pi4.ca/win11.iso"
echo.
echo Selected: Windows 11 IoT Enterprise LTSC Evaluation
goto windows_download

:windows10
set "WINDOWS_ISO=%~dp0Windows-10.iso"
set "WINDOWS_URL=https://cdn.server-pi4.ca/win10.iso"
echo.
echo Selected: Windows 10
goto windows_download

:windows_download
echo.
echo Downloading Windows ISO...
echo Destination: "%WINDOWS_ISO%"
call :download "%WINDOWS_URL%" "%WINDOWS_ISO%"
if errorlevel 1 goto error

echo.
echo Mounting Windows ISO and launching Setup...
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; try { $p=$env:WINDOWS_ISO; $img=Get-DiskImage -ImagePath $p -ErrorAction SilentlyContinue; if(-not $img -or -not $img.Attached) { $img=Mount-DiskImage -ImagePath $p -PassThru }; $vol=$img | Get-Disk | Get-Partition | Get-Volume | Where-Object { $_.DriveLetter } | Select-Object -First 1; if(-not $vol) { throw 'Could not find a drive letter for the mounted ISO.' }; $setup=('{0}:\setup.exe' -f $vol.DriveLetter); if(-not (Test-Path -LiteralPath $setup)) { throw ('setup.exe was not found at ' + $setup) }; Write-Host ('Launching ' + $setup); Start-Process -FilePath $setup } catch { Write-Error $_; exit 1 }"
if errorlevel 1 goto error

echo.
echo Windows Setup has been launched. Follow the installer to continue.
echo The ISO remains mounted.
pause
exit /b 0

:windows_cancel
echo Cancelled.
exit /b 0

:activate
echo Running Activation Utilities.

powershell -c start "powershell" -ArgumentList "-c irm https://get.activated.win | iex" -Verb RunAs
if errorlevel 1 goto error

echo Utilities started.
pause
exit /b 0

:error
echo.
echo ERROR: Something failed!
pause
exit /b 1

:download
set "DOWNLOAD_URL=%~1"
set "DOWNLOAD_FILE=%~2"

where.exe curl.exe >nul 2>&1
if not errorlevel 1 (
    echo Trying curl.exe...
    curl.exe -fL -o "%DOWNLOAD_FILE%" "%DOWNLOAD_URL%"
    if not errorlevel 1 exit /b 0
    echo curl.exe failed. Removing incomplete file...
    if exist "%DOWNLOAD_FILE%" del /f /q "%DOWNLOAD_FILE%"
) else (
    echo curl.exe not found. Skipping curl fallback.
)

echo Trying PowerShell Invoke-WebRequest...
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; try { Invoke-WebRequest -UseBasicParsing -Uri $env:DOWNLOAD_URL -OutFile $env:DOWNLOAD_FILE; exit 0 } catch { Write-Host $_; exit 1 }"
if not errorlevel 1 exit /b 0
echo PowerShell download failed. Removing incomplete file...
if exist "%DOWNLOAD_FILE%" del /f /q "%DOWNLOAD_FILE%"

where.exe certutil.exe >nul 2>&1
if errorlevel 1 (
    echo certutil.exe not found. No download methods remain.
    exit /b 1
)

echo Trying certutil.exe as the final fallback...
certutil.exe -urlcache -split -f "%DOWNLOAD_URL%" "%DOWNLOAD_FILE%"
if not errorlevel 1 exit /b 0

echo certutil.exe download failed.
if exist "%DOWNLOAD_FILE%" del /f /q "%DOWNLOAD_FILE%"
exit /b 1
