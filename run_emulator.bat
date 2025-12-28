@echo off
REM Script chay nhanh cho Motion Tracker

echo ========================================
echo    MOTION TRACKER - QUICK START
echo ========================================
echo.

echo [1/3] Kiem tra emulator...
flutter emulators
echo.

echo [2/3] Ban muon:
echo   1. Chay tren emulator dang chay
echo   2. Khoi dong emulator moi
echo.
set /p choice="Chon (1/2): "

if "%choice%"=="2" (
    echo.
    echo Nhap ten emulator tu danh sach tren:
    set /p emu_name="Ten emulator: "
    echo.
    echo Dang khoi dong %emu_name%...
    start flutter emulators --launch %emu_name%
    echo Doi 10 giay de emulator khoi dong...
    timeout /t 10 /nobreak
)

echo.
echo [3/3] Dang chay app...
flutter run

echo.
echo ========================================
echo  HOAN THANH! Bam Enter de dong...
echo ========================================
pause > nul

