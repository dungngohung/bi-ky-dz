@echo off
chcp 65001 >nul
cd /d "%~dp0"

:: --- Cau hinh tai khoan 2 (sua neu dung them tai khoan khac) ---
set "ACC2_GH_USER=tai-khoan-2"
set "ACC2_NAME=Ten2"
set "ACC2_EMAIL=email2@gmail.com"

echo === BUILD & PUSH LEN GITHUB ===
echo [1] dungngohung (DzNg93)
echo [2] %ACC2_GH_USER% (%ACC2_NAME%)
echo.
choice /C 12 /N /M "Chon tai khoan (1 hoac 2): "

if errorlevel 2 (
    set "GH_USER=%ACC2_GH_USER%"
    set "GIT_NAME=%ACC2_NAME%"
    set "GIT_EMAIL=%ACC2_EMAIL%"
) else (
    set "GH_USER=dungngohung"
    set "GIT_NAME=DzNg93"
    set "GIT_EMAIL=ngohungdung93@gmail.com"
)

if "%GH_USER%"=="tai-khoan-2" (
    echo.
    echo [Luu y] Ban chua dien thong tin tai khoan 2 o dau file push-github.bat.
    pause
    exit /b 1
)

git config user.name "%GIT_NAME%"
git config user.email "%GIT_EMAIL%"

echo.
echo Dang build...
node build.js || goto :fail

echo.
echo Dang kiem tra thay doi...
git add -A
git diff --cached --quiet
if errorlevel 1 (
    git commit -m "Update tips" || goto :fail
) else (
    echo Khong co thay doi moi de commit.
)

echo.
echo Dang push len GitHub (%GH_USER%)...
git push https://%GH_USER%@github.com/dungngohung/bi-ky-dz.git main || goto :fail

echo.
echo Thanh cong!
pause
exit /b 0

:fail
echo.
echo Co loi xay ra, da dung lai!
pause
exit /b 1
