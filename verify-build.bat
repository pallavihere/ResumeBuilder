@echo off
REM Resume Builder - Build Verification Script
REM This script verifies that the WAR file was built successfully

echo ========================================
echo Resume Builder - Build Verification
echo ========================================
echo.

REM Check if Maven is installed
echo [1/4] Checking Maven installation...
where mvn >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Maven is not installed or not in PATH
    echo Please install Maven and add it to your PATH
    echo See DEPLOYMENT.md for installation instructions
    exit /b 1
)
echo [OK] Maven is installed
mvn -version
echo.

REM Check if Java is installed
echo [2/4] Checking Java installation...
where java >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Java is not installed or not in PATH
    echo Please install JDK 8 or higher
    exit /b 1
)
echo [OK] Java is installed
java -version
echo.

REM Check if WAR file exists
echo [3/4] Checking for WAR file...
if exist "target\resume-builder.war" (
    echo [OK] WAR file found: target\resume-builder.war
    dir target\resume-builder.war
) else (
    echo [WARNING] WAR file not found
    echo Run 'mvn clean package' to build the application
    exit /b 1
)
echo.

REM Verify WAR file contents
echo [4/4] Verifying WAR file contents...
jar -tf target\resume-builder.war | findstr /C:"WEB-INF/web.xml" >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo [OK] WAR file contains web.xml
) else (
    echo [ERROR] WAR file is corrupted or incomplete
    exit /b 1
)

jar -tf target\resume-builder.war | findstr /C:"WEB-INF/classes" >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo [OK] WAR file contains compiled classes
) else (
    echo [ERROR] WAR file is missing compiled classes
    exit /b 1
)

jar -tf target\resume-builder.war | findstr /C:"WEB-INF/lib" >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo [OK] WAR file contains dependencies
) else (
    echo [WARNING] WAR file may be missing dependencies
)

echo.
echo ========================================
echo Build Verification Complete!
echo ========================================
echo.
echo Next Steps:
echo 1. Deploy WAR file to Tomcat webapps directory
echo 2. Start Tomcat server
echo 3. Access: http://localhost:8080/resume-builder/
echo.
echo For deployment instructions, see DEPLOYMENT.md
echo.

exit /b 0
