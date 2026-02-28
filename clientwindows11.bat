@echo off
title 🔧 Menambahkan Printer Jaringan (Pesona Musi)
color 0A

:: === KONFIGURASI ===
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

:: === CEK HAK ADMINISTRATOR ===
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo ⚠️  Jalankan script ini sebagai Administrator.
    echo Klik kanan file BAT ini → "Run as administrator"
    pause
    exit /b
)

:: === CEK APAKAH PRINTER SUDAH ADA ===
echo 🔍 Mengecek apakah printer %PRINTER_NAME% sudah terpasang...
powershell -Command "if (Get-Printer -Name '%PRINTER_NAME%' -ErrorAction SilentlyContinue) { exit 0 } else { exit 1 }"
if %errorlevel%==0 (
    echo ⚠️ Printer "%PRINTER_NAME%" sudah terpasang.
    echo Selesai.
    pause
    exit /b
)

:: === CEK SCRIPT ADMIN UNTUK PORT TCP ===
set "SCRIPT_PATH=%windir%\System32\Printing_Admin_Scripts\en-US\prnport.vbs"
if not exist "%SCRIPT_PATH%" (
    for /d %%D in ("%windir%\System32\Printing_Admin_Scripts\*") do (
        if exist "%%D\prnport.vbs" set "SCRIPT_PATH=%%D\prnport.vbs"
    )
)

:: === TAMBAH PORT TCP/IP ===
echo ➕ Membuat port TCP/IP untuk printer...
cscript //nologo "%SCRIPT_PATH%" -a -r %PORT_NAME% -h %SERVER_IP% -o raw -n 9100

:: === TAMBAH PRINTER ===
echo 🖨️ Menambahkan printer "%PRINTER_NAME%" ...
rundll32 printui.dll,PrintUIEntry /if /b "%PRINTER_NAME%" /r "%PORT_NAME%" /m "%DRIVER_NAME%"

if %errorlevel%==0 (
    echo ✅ Printer "%PRINTER_NAME%" berhasil ditambahkan!
) else (
    echo ❌ Gagal menambahkan printer.
    echo Pastikan driver "%DRIVER_NAME%" sudah terpasang di sistem ini.
)

echo.
pause
