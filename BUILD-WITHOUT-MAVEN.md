# Building Resume Builder Without Maven

If you don't have Maven installed and want to build the application manually, follow this guide.

## Option 1: Install Maven (Recommended)

Maven automates the build process and is the recommended approach. See [DEPLOYMENT.md](DEPLOYMENT.md#maven-installation-steps-windows) for installation instructions.

## Option 2: Manual Build Process

### Prerequisites

1. **Java JDK 8+** installed
2. **Download Dependencies** manually

### Step 1: Download Required JAR Files

Download these JAR files and place them in a `lib` directory:

#### Runtime Dependencies
- `javax.servlet-api-4.0.1.jar` - https://repo1.maven.org/maven2/javax/servlet/javax.servlet-api/4.0.1/
- `javax.servlet.jsp-api-2.3.3.jar` - https://repo1.maven.org/maven2/javax/servlet/jsp/javax.servlet.jsp-api/2.3.3/
- `jstl-1.2.jar` - https://repo1.maven.org/maven2/javax/servlet/jstl/1.2/
- `jaxb-api-2.3.1.jar` - https://repo1.maven.org/maven2/javax/xml/bind/jaxb-api/2.3.1/
- `jaxb-runtime-2.3.1.jar` - https://repo1.maven.org/maven2/org/glassfish/jaxb/jaxb-runtime/2.3.1/
- `pdfbox-2.0.27.jar` - https://repo1.maven.org/maven2/org/apache/pdfbox/pdfbox/2.0.27/
- `fontbox-2.0.27.jar` - https://repo1.maven.org/maven2/org/apache/pdfbox/fontbox/2.0.27/
- `commons-logging-1.2.jar` - https://repo1.maven.org/maven2/commons-logging/commons-logging/1.2/

#### Test Dependencies (Optional)
- `junit-jupiter-5.9.2.jar`
- `mockito-core-5.2.0.jar`

### Step 2: Compile Java Source Files

```batch
REM Create output directory
mkdir target\classes

REM Compile all Java files
javac -d target\classes ^
  -cp "lib\*" ^
  -sourcepath src\main\java ^
  src\main\java\com\resumebuilder\model\*.java ^
  src\main\java\com\resumebuilder\exception\*.java ^
  src\main\java\com\resumebuilder\dao\*.java ^
  src\main\java\com\resumebuilder\service\*.java ^
  src\main\java\com\resumebuilder\servlet\*.java ^
  src\main\java\com\resumebuilder\util\*.java
```

### Step 3: Create WAR File Structure

```batch
REM Create WAR directory structure
mkdir target\resume-builder
mkdir target\resume-builder\WEB-INF
mkdir target\resume-builder\WEB-INF\classes
mkdir target\resume-builder\WEB-INF\lib
mkdir target\resume-builder\WEB-INF\jsp
mkdir target\resume-builder\WEB-INF\data
mkdir target\resume-builder\WEB-INF\data\resumes
mkdir target\resume-builder\css
mkdir target\resume-builder\js
mkdir target\resume-builder\images

REM Copy compiled classes
xcopy /E /I target\classes\* target\resume-builder\WEB-INF\classes\

REM Copy dependencies (exclude provided scope)
copy lib\jstl-1.2.jar target\resume-builder\WEB-INF\lib\
copy lib\jaxb-api-2.3.1.jar target\resume-builder\WEB-INF\lib\
copy lib\jaxb-runtime-2.3.1.jar target\resume-builder\WEB-INF\lib\
copy lib\pdfbox-2.0.27.jar target\resume-builder\WEB-INF\lib\
copy lib\fontbox-2.0.27.jar target\resume-builder\WEB-INF\lib\
copy lib\commons-logging-1.2.jar target\resume-builder\WEB-INF\lib\

REM Copy web resources
copy src\main\webapp\WEB-INF\web.xml target\resume-builder\WEB-INF\
xcopy /E /I src\main\webapp\WEB-INF\jsp\* target\resume-builder\WEB-INF\jsp\
xcopy /E /I src\main\webapp\css\* target\resume-builder\css\
xcopy /E /I src\main\webapp\js\* target\resume-builder\js\
copy src\main\webapp\index.jsp target\resume-builder\

REM Create .gitkeep for data directory
type nul > target\resume-builder\WEB-INF\data\resumes\.gitkeep
```

### Step 4: Package as WAR File

```batch
REM Navigate to WAR directory
cd target\resume-builder

REM Create WAR file using jar command
jar -cvf ..\resume-builder.war *

REM Return to project root
cd ..\..
```

### Step 5: Verify WAR File

```batch
REM Check WAR file exists
dir target\resume-builder.war

REM List WAR contents
jar -tf target\resume-builder.war
```

## Option 3: Use Pre-built WAR

If someone has already built the application with Maven, you can use the pre-built WAR file:

1. Obtain `resume-builder.war` from the build artifacts
2. Skip to deployment step
3. Copy WAR to Tomcat webapps directory

## Automated Build Script (Without Maven)

Save this as `build-manual.bat`:

```batch
@echo off
echo Building Resume Builder manually...
echo.

REM Check Java
where java >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Java not found
    exit /b 1
)

REM Check lib directory
if not exist "lib" (
    echo ERROR: lib directory not found
    echo Please download dependencies first
    exit /b 1
)

REM Compile
echo [1/4] Compiling Java sources...
mkdir target\classes 2>nul
javac -d target\classes -cp "lib\*" -sourcepath src\main\java src\main\java\com\resumebuilder\*\*.java
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Compilation failed
    exit /b 1
)
echo OK

REM Create structure
echo [2/4] Creating WAR structure...
mkdir target\resume-builder\WEB-INF\classes 2>nul
mkdir target\resume-builder\WEB-INF\lib 2>nul
mkdir target\resume-builder\WEB-INF\jsp 2>nul
mkdir target\resume-builder\WEB-INF\data\resumes 2>nul
mkdir target\resume-builder\css 2>nul
mkdir target\resume-builder\js 2>nul
echo OK

REM Copy files
echo [3/4] Copying files...
xcopy /E /I /Q target\classes\* target\resume-builder\WEB-INF\classes\
copy /Y lib\*.jar target\resume-builder\WEB-INF\lib\ >nul
copy /Y src\main\webapp\WEB-INF\web.xml target\resume-builder\WEB-INF\ >nul
xcopy /E /I /Q src\main\webapp\WEB-INF\jsp\* target\resume-builder\WEB-INF\jsp\
xcopy /E /I /Q src\main\webapp\css\* target\resume-builder\css\
xcopy /E /I /Q src\main\webapp\js\* target\resume-builder\js\
copy /Y src\main\webapp\index.jsp target\resume-builder\ >nul
echo OK

REM Create WAR
echo [4/4] Creating WAR file...
cd target\resume-builder
jar -cf ..\resume-builder.war *
cd ..\..
echo OK

echo.
echo Build complete: target\resume-builder.war
echo.
```

## Troubleshooting Manual Build

### Compilation Errors

**Problem**: `package javax.servlet does not exist`  
**Solution**: Ensure servlet-api JAR is in lib directory

**Problem**: `cannot find symbol`  
**Solution**: Check all dependencies are downloaded

### JAR Command Not Found

**Problem**: `jar is not recognized`  
**Solution**: JAR tool comes with JDK. Ensure JDK (not just JRE) is installed

### Missing Dependencies

**Problem**: Application fails to start  
**Solution**: Verify all runtime JARs are in `WEB-INF/lib`

## Why Maven is Better

Manual building is tedious and error-prone. Maven provides:

- **Automatic dependency management**: Downloads all dependencies automatically
- **Consistent builds**: Same result every time
- **Testing integration**: Runs tests before packaging
- **Plugin ecosystem**: Additional build tools available
- **Industry standard**: Used by most Java projects

**Recommendation**: Install Maven for a better development experience.

---

For Maven installation, see [DEPLOYMENT.md](DEPLOYMENT.md#maven-installation-steps-windows)
