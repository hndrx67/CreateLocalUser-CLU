@echo off
title Local User Manager - Made for Baby  
color 0a

:menu
cls
echo ================================
echo     Local User Manager  
echo ================================
echo.
echo 1. Create Local User
echo 2. Delete Local User
echo 3. Change User Password
echo 4. Add User to Administrators
echo 5. Remove User from Administrators
echo 6. List All Users
echo 7. Exit
echo.
set /p choice="Baby, choose an option: "

if "%choice%"=="1" goto create
if "%choice%"=="2" goto delete
if "%choice%"=="3" goto changepass
if "%choice%"=="4" goto addadmin
if "%choice%"=="5" goto removeadmin
if "%choice%"=="6" goto listusers
if "%choice%"=="7" exit
goto menu

:create
cls
echo   Create a Local User  
set /p uname="Enter username: "
set /p pass="Enter password (leave blank for none): "
net user "%uname%" "%pass%" /add
echo.
echo Baby, the user "%uname%" is created now  
pause
goto menu

:delete
cls
echo   Delete Local User  
set /p uname="Enter username to delete: "
net user "%uname%" /delete
echo.
echo It's gone baby... user "%uname%" has been deleted  
pause
goto menu

:changepass
cls
echo   Change Password  
set /p uname="Enter username: "
set /p pass="Enter new password: "
net user "%uname%" "%pass%"
echo.
echo Password updated, baby  
pause
goto menu

:addadmin
cls
echo   Add User to Administrators  
set /p uname="Enter username: "
net localgroup administrators "%uname%" /add
echo.
echo "%uname%" is now an admin, baby  
pause
goto menu

:removeadmin
cls
echo   Remove User from Administrators  
set /p uname="Enter username: "
net localgroup administrators "%uname%" /delete
echo.
echo "%uname%" is no longer an admin baby  
pause
goto menu

:listusers
cls
echo   Listing All Users  
net user
echo.
pause
goto menu
