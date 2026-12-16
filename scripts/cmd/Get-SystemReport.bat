@echo off
chcp 65001 >nul
set "REPORT=%USERPROFILE%\Desktop\System_Report.txt"

echo Bezig met verzamelen van systeemgegevens... / Collecting system info...

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$os = Get-CimInstance Win32_OperatingSystem; " ^
  "$cs = Get-CimInstance Win32_ComputerSystem; " ^
  "$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1; " ^
  "$bios = Get-CimInstance Win32_BIOS; " ^
  "$disk = Get-CimInstance Win32_LogicalDisk -Filter \"DeviceID='C:'\"; " ^
  "$biosDate = $bios.ReleaseDate; " ^
  "$biosAge = [math]::Floor(((Get-Date) - $biosDate).TotalDays / 365.25); " ^
  "$biosStatus = if ($biosAge -gt 2) { \"Outdated ($biosAge yrs old) - Check manufacturer website / Verouderd - Controleer website fabrikant\" } else { \"Up-to-date ($biosAge yrs old) / Actueel\" }; " ^
  "$ramGB = [math]::Round($cs.TotalPhysicalMemory / 1GB, 2); " ^
  "$freeGB = [math]::Round($disk.FreeSpace / 1GB, 2); " ^
  "$sizeGB = [math]::Round($disk.Size / 1GB, 2); " ^
  "$out = @(" ^
  "'===================================================', " ^
  "'SYSTEM DIAGNOSTIC REPORT / SYSTEEM DIAGNOSE RAPPORT', " ^
  "\"Date / Datum: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')\", " ^
  "'===================================================', " ^
  "'', " ^
  "'[1] OS & HARDWARE MODEL:', " ^
  "\"OS Name: $($os.Caption) ($($os.Version))\", " ^
  "\"System Manufacturer: $($cs.Manufacturer)\", " ^
  "\"System Model: $($cs.Model)\", " ^
  "\"Total Physical Memory: $ramGB GB\", " ^
  "'', " ^
  "'[2] PROCESSOR (CPU):', " ^
  "\"Name: $($cpu.Name)\", " ^
  "'', " ^
  "'[3] BIOS & UPDATE ADVICE / BIOS-VERSIE & ADVIES:', " ^
  "\"SMBIOSBIOSVersion: $($bios.SMBIOSBIOSVersion)\", " ^
  "\"BIOS Release Date: $($biosDate.ToString('yyyy-MM-dd'))\", " ^
  "\"Status: $biosStatus\", " ^
  "'', " ^
  "'[4] STORAGE / OPSLAGRUIMTE (Disk C:):', " ^
  "\"FreeSpace: $freeGB GB / Size: $sizeGB GB\", " ^
  "'', " ^
  "'===================================================', " ^
  "'Controleer a.u.b. deze informatie met ICT-beheer.', " ^
  "'==================================================='" ^
  "); " ^
  "$out | Out-File -FilePath $env:REPORT -Encoding UTF8"

if exist "%REPORT%" (
    start notepad.exe "%REPORT%"
) else (
    echo [FOUT] Het rapport kon niet worden aangemaakt.
    pause
)