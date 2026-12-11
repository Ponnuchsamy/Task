
@echo off
title Windows System Monitor
color 0A

:menu
cls
echo ==================================
echo       WINDOWS SYSTEM MONITOR
echo ==================================
echo.
echo 1. Start System Monitor
echo 2. View CPU Usage
echo 3. View RAM Usage
echo 4. View Disk Usage
echo 5. Top 5 Memory Processes
echo 6. Exit
echo.
echo ==================================
set /p choice=Enter your choice (1-6):

if "%choice%"=="1" goto monitor
if "%choice%"=="2" goto cpu
if "%choice%"=="3" goto ram
if "%choice%"=="4" goto disk
if "%choice%"=="5" goto processes
if "%choice%"=="6" exit

echo Invalid choice!
pause
goto menu

:monitor
cls
echo ==================================
echo         LIVE SYSTEM MONITOR
echo ==================================
powershell -NoProfile -Command "$os=Get-CimInstance Win32_OperatingSystem; $cpu=(Get-CimInstance Win32_Processor | Measure-Object -Property LoadPercentage -Average).Average; $total=$os.TotalVisibleMemorySize; $free=$os.FreePhysicalMemory; $used=$total-$free; Write-Host 'CPU Usage:' $cpu '%%'; Write-Host ('RAM Usage: {0:N2}%%' -f ($used/$total*100)); Write-Host ('RAM Used: {0:N2} GB' -f ($used/1MB)); Write-Host ('RAM Total: {0:N2} GB' -f ($total/1MB)); Write-Host ''; Write-Host 'DISK USAGE'; Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | ForEach-Object { Write-Host $_.DeviceID ('Used: {0:N2} GB' -f (($_.Size-$_.FreeSpace)/1GB)) ('Free: {0:N2} GB' -f ($_.FreeSpace/1GB)) }; Write-Host ''; Write-Host 'TOP 5 MEMORY PROCESSES'; Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 5 ProcessName,Id,@{N='Memory(MB)';E={[math]::Round($_.WorkingSet64/1MB,2)}} | Format-Table -AutoSize"

timeout /t 5 /nobreak >nul
goto monitor

:cpu
cls
echo ===== CPU USAGE =====
powershell -NoProfile -Command "Get-CimInstance Win32_Processor | Select-Object Name,LoadPercentage | Format-Table -AutoSize"
pause
goto menu

:ram
cls
echo ===== RAM USAGE =====
powershell -NoProfile -Command "$o=Get-CimInstance Win32_OperatingSystem; $u=$o.TotalVisibleMemorySize-$o.FreePhysicalMemory; Write-Host ('Total RAM: {0:N2} GB' -f ($o.TotalVisibleMemorySize/1MB)); Write-Host ('Used RAM: {0:N2} GB' -f ($u/1MB)); Write-Host ('Free RAM: {0:N2} GB' -f ($o.FreePhysicalMemory/1MB)); Write-Host ('Usage: {0:N2}%%' -f ($u/$o.TotalVisibleMemorySize*100))"
pause
goto menu

:disk
cls
echo ===== DISK USAGE =====
powershell -NoProfile -Command "Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | Select-Object DeviceID,@{N='Total(GB)';E={[math]::Round($_.Size/1GB,2)}},@{N='Free(GB)';E={[math]::Round($_.FreeSpace/1GB,2)}},@{N='Used(GB)';E={[math]::Round(($_.Size-$_.FreeSpace)/1GB,2)}} | Format-Table -AutoSize"
pause
goto menu

:processes
cls
echo ===== TOP 5 MEMORY PROCESSES =====
powershell -NoProfile -Command "Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 5 ProcessName,Id,@{N='Memory(MB)';E={[math]::Round($_.WorkingSet64/1MB,2)}} | Format-Table -AutoSize"
pause
goto menu
