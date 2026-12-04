@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

cd /d "%~dp0.."
echo ======================================================
echo    ADMIN LE MINH TTS - CONG CU DONG GOI APK
echo ======================================================
echo.

:: Tim Flutter SDK
set "FLUTTER_CMD=flutter"
where flutter >nul 2>&1
if %ERRORLEVEL% neq 0 (
    if exist "C:\flutter\bin\flutter.bat" (
        set "FLUTTER_CMD=C:\flutter\bin\flutter.bat"
    ) else (
        echo [LOI] Khong tim thay Flutter SDK! Vui long kiem tra PATH hoac C:\flutter\bin\flutter.bat
        pause
        exit /b 1
    )
)

:: Doc version tu pubspec.yaml
for /f "tokens=2 delims=: " %%a in ('findstr /r "^version:" pubspec.yaml') do (
    set "FULL_VER=%%a"
)

:: Tach phan version truoc dau + (vi du: 1.0.3 tu 1.0.3+4)
for /f "tokens=1 delims=+" %%v in ("!FULL_VER!") do (
    set "APP_VER=%%v"
)

echo [*] Phien ban hien tai: V!APP_VER! (Build !FULL_VER!)
echo [*] Dang bien dich Release APK bang Flutter...
echo.

call %FLUTTER_CMD% build apk --release
if %ERRORLEVEL% neq 0 (
    echo.
    echo [LOI] Bien dich APK that bai!
    pause
    exit /b %ERRORLEVEL%
)

set "SOURCE_APK=build\app\outputs\flutter-apk\app-release.apk"
set "OUT_NAME=LeMinhTTS_Admin V!APP_VER!.apk"
set "DIST_DIR=dist"
set "DEST_DIR=..\LeMinhTTS_Filecaidat"

if not exist "!DIST_DIR!" mkdir "!DIST_DIR!"

echo.
echo [*] Dang sao chep file APK kem version...
copy /y "!SOURCE_APK!" "!DIST_DIR!\!OUT_NAME!" >nul

if exist "!DEST_DIR!" (
    copy /y "!SOURCE_APK!" "!DEST_DIR!\!OUT_NAME!" >nul
)

echo.
echo ======================================================
echo  THANH CONG! File APK da duoc tao:
echo  - !DIST_DIR!\!OUT_NAME!
if exist "!DEST_DIR!" (
echo  - !DEST_DIR!\!OUT_NAME!
)
echo ======================================================
echo.
pause
