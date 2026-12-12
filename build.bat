@echo off
echo ===================================
echo Building Android ADB Bridge (Detached)
echo ===================================

echo [1/3] Checking for required binaries...
if not exist "ffmpeg.exe" (
    echo [ERROR] ffmpeg.exe is missing! Please place the FFmpeg essentials binary in this folder.
    pause
    exit /b 1
)
if not exist "adb.exe" (
    echo [ERROR] adb.exe is missing!
    pause
    exit /b 1
)

echo [2/3] Compiling Go Binary...
go build -ldflags="-s -w -H=windowsgui" -o AndroidBridge.exe main.go
if %errorlevel% neq 0 (
    echo [ERROR] Go build failed!
    pause
    exit /b %errorlevel%
)

echo [3/3] Compiling Inno Setup Installer...
"C:\Program Files\Inno Setup 7\ISCC.exe" setup.iss
if %errorlevel% neq 0 (
    echo [ERROR] Inno Setup compilation failed!
    pause
    exit /b %errorlevel%
)

echo ===================================
echo Build Complete! Check the Output folder.
echo ===================================
pause