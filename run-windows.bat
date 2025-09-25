@echo off
echo ========================================
echo Transportation Server - Windows Launcher
echo ========================================
echo.

REM Check Java version
echo Checking Java version...
java -version 2>&1 | findstr /i "version"
if %ERRORLEVEL% neq 0 (
    echo ERROR: Java is not installed or not in PATH
    echo Please install Java 17 or higher
    pause
    exit /b 1
)

REM Check if MySQL password is set
if "%MYSQL_PASSWORD%"=="" (
    echo WARNING: MYSQL_PASSWORD environment variable is not set
    echo Using default password 'password'
    set MYSQL_PASSWORD=password
)

echo.
echo Starting Spring Boot application with MySQL...
echo Database: MySQL 8.0
echo Port: 5300
echo.

REM Run with dev profile for better logging
gradlew.bat bootRun --args="--spring.profiles.active=dev"

pause