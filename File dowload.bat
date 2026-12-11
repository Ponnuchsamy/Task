
@echo off
title SIMPLE FILE DOWNLOADER
color 0A

:menu
cls
echo ==============================
echo      SIMPLE FILE DOWNLOADER
echo ==============================
echo.
echo 1. Download Sample PDF
echo 2. Download Another File
echo 3. Open Download Folder
echo 4. Exit
echo.
echo ==============================
set /p choice=Enter your choice (1/2/3/4):

if "%choice%"=="1" (
    set "url=https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf"
    set "filename=sample.pdf"
    goto download
) else if "%choice%"=="2" (
    set /p url=Enter File URL:
    set /p filename=Enter File Name:
    goto download
) else if "%choice%"=="3" (
    if not exist Downloads mkdir Downloads
    start "" "%cd%\Downloads"
    goto menu
) else if "%choice%"=="4" (
    echo Bye!
    exit
) else (
    echo Wrong choice! Try again.
    pause
    goto menu
)

:download
cls
if not exist Downloads mkdir Downloads

echo ==============================
echo       DOWNLOADING FILE
echo ==============================
echo.
echo URL: %url%
echo File: %filename%
echo.
echo Please wait...

powershell -NoProfile -Command "$ProgressPreference='SilentlyContinue'; try { Invoke-WebRequest -Uri '%url%' -OutFile ('Downloads\%filename%') -ErrorAction Stop; Write-Host 'Download Successful!' -ForegroundColor Green } catch { Write-Host 'Download Failed!' -ForegroundColor Red; Write-Host $_.Exception.Message }"

echo.
echo File Location: Downloads\%filename%
pause
goto menu
