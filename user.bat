
@echo off
title WINDOWS USER MANAGER
color 0A

:menu
cls
echo ==============================
echo        WINDOWS USER MANAGER
echo ==============================
echo.
echo 1. Create New User
echo 2. Delete User
echo 3. List All Users
echo 4. Exit
echo.
echo ==============================
set /p choice=Enter your choice (1/2/3/4):

if "%choice%"=="1" goto create
if "%choice%"=="2" goto delete
if "%choice%"=="3" goto list
if "%choice%"=="4" exit

echo Wrong choice! Try again.
pause
goto menu

:create
cls
echo ==============================
echo         CREATE NEW USER
echo ==============================
echo.
set /p username=Enter New Username:
set /p password=Enter Password:

net user "%username%" "%password%" /add

if errorlevel 1 (
    echo.
    echo User Creation Failed!
) else (
    echo.
    echo User Created Successfully!
)
pause
goto menu

:delete
cls
echo ==============================
echo          DELETE USER
echo ==============================
echo.
net user
echo.
set /p username=Enter Username to Delete:

echo.
echo Are you sure you want to delete %username%?
choice /c YN /m "Confirm deletion"

if errorlevel 2 goto menu

net user "%username%" /delete

if errorlevel 1 (
    echo User Deletion Failed!
) else (
    echo User Deleted Successfully!
)
pause
goto menu

:list
cls
echo ==============================
echo          ALL USERS
echo ==============================
echo.
net user
echo.
pause
goto menu
