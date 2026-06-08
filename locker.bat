@echo off
title Folder Locker
color 0A

set "PASSWORD=12345"

:MENU
cls
echo =========================================
echo            FOLDER LOCKER
echo =========================================
echo.
echo [1] Lock Folder
echo [2] Unlock Folder
echo [3] Exit
echo.

set /p "CHOICE=Select option: "

if "%CHOICE%"=="1" goto LOCK
if "%CHOICE%"=="2" goto UNLOCK
if "%CHOICE%"=="3" exit

goto MENU

:LOCK
cls
set /p "FOLDER=Enter folder name to lock: "

if not exist "%FOLDER%" (
    echo.
    echo [ERROR] Folder not found!
    pause
    goto MENU
)

ren "%FOLDER%" "%FOLDER%.{21EC2020-3AEA-1069-A2DD-08002B30309D}"
attrib +h +s "%FOLDER%.{21EC2020-3AEA-1069-A2DD-08002B30309D}"

echo.
echo [SUCCESS] Folder locked!
pause
goto MENU

:UNLOCK
cls
set /p "FOLDER=Enter folder name to unlock: "

set /p "INPUT=Enter password: "

if NOT "%INPUT%"=="%PASSWORD%" (
    echo.
    echo [ERROR] Wrong password!
    pause
    goto MENU
)

attrib -h -s "%FOLDER%.{21EC2020-3AEA-1069-A2DD-08002B30309D}"
ren "%FOLDER%.{21EC2020-3AEA-1069-A2DD-08002B30309D}" "%FOLDER%"

echo.
echo [SUCCESS] Folder unlocked!
pause
goto MENU