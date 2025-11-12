@echo off

net session >nul 2>&1
if %errorlevel% neq 0 (
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs -WorkingDirectory '%cd%'"
  exit /b
)

title EVILS NETWORK RESET - FULL CLEAN - CODED BY KAYC
color 0A
echo ======================================================================
echo            EVILS NETWORK RESET - FULL CLEAN - CODED BY KAYC
echo ======================================================================
echo.
echo "  ________      _______ _       _____   _______ ____   ____  _  "     
echo " |  ____\ \    / /_   _| |     / ____| |__   __/ __ \ / __ \| | "     
echo " | |__   \ \  / /  | | | |    | (___      | | | |  | | |  | | | "    
echo " |  __|   \ \/ /   | | | |     \___ \     | | | |  | | |  | | | "    
echo " | |____   \  /   _| |_| |____ ____) |    | | | |__| | |__| | |____ " 
echo " |______|   \/   |_____|______|_____/     |_|  \____/ \____/|______|"
echo "                                                                    "  

timeout /t 3 >nul
echo [RESET] Dang lam sach hoan toan ket noi mang ...
echo.
echo [!] Dung tat di nhe!
echo.
echo [KAYC] Doi thong bao: Hoan tat! chon YES de khoi dong lai may.(may nha)
echo.
echo [KAYC] May net thi khong can khoi dong lai chon NO.(may net)

timeout /t 3 >nul

takeown /f "%temp%" /r /d y >nul 2>&1
icacls "%temp%" /grant %username%:F /T /C >nul 2>&1
del /f /s /q /a "%temp%\*.*" >nul 2>&1
for /d %%p in ("%temp%\*") do rmdir /s /q "%%p" >nul 2>&1

takeown /f "C:\Windows\Temp" /r /d y >nul 2>&1
icacls "C:\Windows\Temp" /grant Administrators:F /T /C >nul 2>&1
del /f /s /q /a "C:\Windows\Temp\*.*" >nul 2>&1
for /d %%p in ("C:\Windows\Temp\*") do rmdir /s /q "%%p" >nul 2>&1

takeown /f "C:\Windows\Prefetch" /r /d y >nul 2>&1
del /s /f /q /a "C:\Windows\Prefetch\*.*" >nul 2>&1

powershell -NoProfile -ExecutionPolicy Bypass -Command "Set-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Services\tzautoupdate' -Name 'Start' -Value 4" >nul 2>&1
powershell -NoProfile -ExecutionPolicy Bypass -Command "Set-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Services\w32time\Parameters' -Name 'Type' -Value 'NoSync'" >nul 2>&1
net stop w32time  >nul 2>&1
net start w32time >nul 2>&1
w32tm /config /manualpeerlist:"time.windows.com,0x1" /syncfromflags:manual /reliable:YES /update >nul 2>&1
w32tm /resync /nowait >nul 2>&1
w32tm /query /status | findstr /C:"Stratum" >nul 2>&1
if %errorlevel% neq 0 (
  w32tm /config /manualpeerlist:"time.nist.gov,0x1" /syncfromflags:manual /reliable:YES /update >nul 2>&1
  w32tm /resync /nowait >nul 2>&1
  w32tm /query /status | findstr /C:"Stratum" >nul 2>&1
  if %errorlevel% neq 0 (
    w32tm /config /manualpeerlist:"pool.ntp.org,0x1" /syncfromflags:manual /reliable:YES /update >nul 2>&1
    w32tm /resync /nowait >nul 2>&1
  )
)

ipconfig /flushdns >nul 2>&1
arp -d * >nul 2>&1

netsh int ip reset >nul 2>&1
netsh winsock reset >nul 2>&1
netsh winhttp reset proxy >nul 2>&1

ipconfig /release >nul 2>&1
ipconfig /renew >nul 2>&1

nbtstat -R >nul 2>&1
nbtstat -RR >nul 2>&1

for /f "tokens=1,*" %%i in ('netsh interface show interface ^| findstr /I "Wi-Fi Ethernet"') do (
    netsh interface set interface "%%j" admin=DISABLED >nul 2>&1
    timeout /t 3 >nul 2>&1
    netsh interface set interface "%%j" admin=ENABLED >nul 2>&1
)

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
"Add-Type -AssemblyName System.Windows.Forms; $r = [System.Windows.Forms.MessageBox]::Show('(Khuyen nghi) Khoi dong lai may de ap dung thay doi khong? May nha thi chon YES / May net thi chon NO','EVILS NETWORK RESET - By KAYC - Hoan tat!', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Information); if ($r -eq [System.Windows.Forms.DialogResult]::Yes) { Start-Process -FilePath 'shutdown' -ArgumentList '/r','/t','3','/c','\"EVILS NETWORK RESET - Hoan tat! May se khoi dong lai.\"' }"

exit
