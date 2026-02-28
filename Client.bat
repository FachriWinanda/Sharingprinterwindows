@echo off
title 🔧 Menambahkan Printer Jaringan (Pesona Musi)
color 0A

:: === Konfigurasi ===
set "PRINTER_NAME=Printer Office"
set "SERVER_IP=100.68.254.47"
set "PORT_NAME=IP_%SERVER_IP%"
set "DRIVER_NAME=Canon G2010 series"

echo.
echo ==========================================
echo   🖨️  Menambahkan Printer Jaringan
echo   IP Server  : %SERVER_IP%
echo   Port       : 9100 (Raw)
echo   Driver     : %DRIVER_NAME%
echo ==========================================
echo.

:: Cek apakah printer sudah ada
echo 🔍 Mengecek apakah printer %PRINTER_NAME% sudah terpasang...
wmic printer get name | find /I "%PRINTER_NAME%" >nul
if %errorlevel%==0 (
    echo ⚠️ Printer "%PRINTER_NAME%" sudah terpasang.
    echo Selesai.
    pause
    exit /b
)

:: Tambahkan port TCP/IP
echo ➕ Membuat port TCP/IP untuk printer...
cscript //nologo %windir%\System32\Printing_Admin_Scripts\en-US\prnport.vbs -a -r %PORT_NAME% -h %SERVER_IP% -o raw -n 9100

:: Tambahkan printer dengan driver yang sesuai
echo 🖨️ Menambahkan printer "%PRINTER_NAME%" ...
rundll32 printui.dll,PrintUIEntry /if /b "%PRINTER_NAME%" /r "%PORT_NAME%" /m "%DRIVER_NAME%"

if %errorlevel%==0 (
    echo ✅ Printer "%PRINTER_NAME%" berhasil ditambahkan!
) else (
    echo ❌ Gagal menambahkan printer. Periksa nama driver dan coba lagi.
)

echo.
pause
