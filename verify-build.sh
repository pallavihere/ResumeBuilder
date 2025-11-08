#!/bin/bash
# Resume Builder - Build Verification Script
# This script verifies that the WAR file was built successfully

echo "========================================"
echo "Resume Builder - Build Verification"
echo "========================================"
echo ""

# Check if Maven is installed
echo "[1/4] Checking Maven installation..."
if ! command -v mvn &> /dev/null; then
    echo "[ERROR] Maven is not installed or not in PATH"
    echo "Please install Maven and add it to your PATH"
    echo "See DEPLOYMENT.md for installation instructions"
    exit 1
fi
echo "[OK] Maven is installed"
mvn -version
echo ""

# Check if Java is installed
echo "[2/4] Checking Java installation..."
if ! command -v java &> /dev/null; then
    echo "[ERROR] Java is not installed or not in PATH"
    echo "Please install JDK 8 or higher"
    exit 1
fi
echo "[OK] Java is installed"
java -version
echo ""

# Check if WAR file exists
echo "[3/4] Checking for WAR file..."
if [ -f "target/resume-builder.war" ]; then
    echo "[OK] WAR file found: target/resume-builder.war"
    ls -lh target/resume-builder.war
else
    echo "[WARNING] WAR file not found"
    echo "Run 'mvn clean package' to build the application"
    exit 1
fi
echo ""

# Verify WAR file contents
echo "[4/4] Verifying WAR file contents..."
if jar -tf target/resume-builder.war | grep -q "WEB-INF/web.xml"; then
    echo "[OK] WAR file contains web.xml"
else
    echo "[ERROR] WAR file is corrupted or incomplete"
    exit 1
fi

if jar -tf target/resume-builder.war | grep -q "WEB-INF/classes"; then
    echo "[OK] WAR file contains compiled classes"
else
    echo "[ERROR] WAR file is missing compiled classes"
    exit 1
fi

if jar -tf target/resume-builder.war | grep -q "WEB-INF/lib"; then
    echo "[OK] WAR file contains dependencies"
else
    echo "[WARNING] WAR file may be missing dependencies"
fi

echo ""
echo "========================================"
echo "Build Verification Complete!"
echo "========================================"
echo ""
echo "Next Steps:"
echo "1. Deploy WAR file to Tomcat webapps directory"
echo "2. Start Tomcat server"
echo "3. Access: http://localhost:8080/resume-builder/"
echo ""
echo "For deployment instructions, see DEPLOYMENT.md"
echo ""

exit 0
