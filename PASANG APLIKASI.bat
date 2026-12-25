@echo off
cd /d "%~dp0"
if not exist index.html goto belum
if not exist pasang.ps1 goto belum
powershell -NoProfile -ExecutionPolicy Bypass -File pasang.ps1
pause
exit /b
:belum
echo Ekstrak dulu semua isi ZIP (Extract All), lalu jalankan lagi file ini.
pause
