# Resume Builder - Deployment Guide

## Table of Contents
1. [Prerequisites](#prerequisites)
2. [Building the Application](#building-the-application)
3. [Deployment Options](#deployment-options)
4. [Configuration](#configuration)
5. [Troubleshooting](#troubleshooting)
6. [Post-Deployment Verification](#post-deployment-verification)

---

## Prerequisites

### Required Software

1. **Java Development Kit (JDK) 8 or higher**
   - Download from: https://www.oracle.com/java/technologies/downloads/
   - Verify installation: `java -version`
   - Set JAVA_HOME environment variable

2. **Apache Maven 3.6 or higher**
   - Download from: https://maven.apache.org/download.cgi
   - Extract to a directory (e.g., `C:\Program Files\Apache\maven`)
   - Add Maven bin directory to PATH environment variable
   - Verify installation: `mvn -version`

3. **Apache Tomcat 9.0 or higher**
   - Download from: https://tomcat.apache.org/download-90.cgi
   - Extract to a directory (e.g., `C:\Program Files\Apache\tomcat`)

### Maven Installation Steps (Windows)

1. Download Maven binary zip archive
2. Extract to `C:\Program Files\Apache\maven`
3. Add to System Environment Variables:
   - Variable: `MAVEN_HOME`
   - Value: `C:\Program Files\Apache\maven`
4. Add to PATH: `%MAVEN_HOME%\bin`
5. Open new command prompt and verify: `mvn -version`

---

## Building the Application

### Step 1: Clean Previous Builds

```bash
mvn clean
```

This removes the `target` directory and all compiled artifacts.

### Step 2: Compile and Package

```bash
mvn package
```

This command will:
- Compile all Java source files
- Run unit tests
- Package the application into a WAR file
- Output: `target/resume-builder.war`

### Step 3: Skip Tests (Optional)

If you want to build without running tests:

```bash
mvn package -DskipTests
```

### Step 4: Verify WAR File

After successful build, verify the WAR file exists:

```bash
dir target\resume-builder.war
```

Expected output: `resume-builder.war` (approximately 5-10 MB)

---

## Deployment Options

### Option 1: Deploy to Local Tomcat

#### Manual Deployment

1. **Stop Tomcat** (if running):
   ```bash
   cd C:\Program Files\Apache\tomcat\bin
   shutdown.bat
   ```

2. **Copy WAR file**:
   ```bash
   copy target\resume-builder.war "C:\Program Files\Apache\tomcat\webapps\"
   ```

3. **Start Tomcat**:
   ```bash
   cd C:\Program Files\Apache\tomcat\bin
   startup.bat
   ```

4. **Verify Deployment**:
   - Tomcat will automatically extract the WAR file
   - Check `webapps\resume-builder` directory is created
   - Check logs: `logs\catalina.out` or `logs\localhost.log`

5. **Access Application**:
   - URL: http://localhost:8080/resume-builder/
   - Default page should load

#### Tomcat Manager Deployment

1. Access Tomcat Manager: http://localhost:8080/manager/html
2. Login with admin credentials (configured in `tomcat-users.xml`)
3. Scroll to "WAR file to deploy" section
4. Click "Choose File" and select `target/resume-builder.war`
5. Click "Deploy"

### Option 2: Deploy to Remote Server

#### Using SCP (Linux/Mac)

```bash
scp target/resume-builder.war user@server:/path/to/tomcat/webapps/
```

#### Using WinSCP (Windows)

1. Open WinSCP
2. Connect to remote server
3. Navigate to Tomcat webapps directory
4. Upload `resume-builder.war`
5. Restart Tomcat on remote server

### Option 3: Docker Deployment (Advanced)

Create `Dockerfile`:

```dockerfile
FROM tomcat:9.0-jdk8
COPY target/resume-builder.war /usr/local/tomcat/webapps/
EXPOSE 8080
CMD ["catalina.sh", "run"]
```

Build and run:

```bash
docker build -t resume-builder .
docker run -p 8080:8080 resume-builder
```

---

## Configuration

### Application Configuration

#### 1. Data Storage Directory

The application stores resume XML files in:
```
WEB-INF/data/resumes/
```

Ensure this directory has write permissions:
- **Windows**: Right-click → Properties → Security → Edit
- **Linux**: `chmod 755 webapps/resume-builder/WEB-INF/data/resumes/`

#### 2. Tomcat Configuration

Edit `conf/server.xml` to customize:

```xml
<Connector port="8080" protocol="HTTP/1.1"
           connectionTimeout="20000"
           redirectPort="8443"
           maxPostSize="10485760" />
```

- `maxPostSize`: Maximum POST request size (10MB for resume uploads)

#### 3. Session Timeout

Edit `WEB-INF/web.xml`:

```xml
<session-config>
    <session-timeout>30</session-timeout>
</session-config>
```

#### 4. Memory Configuration

Edit Tomcat `bin/setenv.bat` (create if doesn't exist):

```batch
set CATALINA_OPTS=-Xms512m -Xmx1024m -XX:MaxPermSize=256m
```

---

## Troubleshooting

### Build Issues

#### Problem: Maven not found
**Solution**: Install Maven and add to PATH (see Prerequisites)

#### Problem: Compilation errors
**Solution**: 
```bash
mvn clean compile
```
Check error messages and ensure JDK 8+ is installed

#### Problem: Test failures
**Solution**: 
```bash
mvn package -DskipTests
```
Or fix failing tests before deployment

### Deployment Issues

#### Problem: WAR not deploying
**Solution**:
1. Check Tomcat logs: `logs/catalina.out`
2. Verify WAR file is not corrupted: `jar -tf target/resume-builder.war`
3. Ensure Tomcat has write permissions to webapps directory

#### Problem: 404 Error
**Solution**:
1. Verify deployment: Check `webapps/resume-builder` exists
2. Check context path: http://localhost:8080/resume-builder/
3. Review `logs/localhost.log` for errors

#### Problem: 500 Internal Server Error
**Solution**:
1. Check application logs in `logs/`
2. Verify data directory exists and has permissions
3. Check JAXB dependencies are included in WAR

#### Problem: ClassNotFoundException
**Solution**:
1. Verify all dependencies in `pom.xml`
2. Rebuild: `mvn clean package`
3. Check `WEB-INF/lib` contains all JARs

### Runtime Issues

#### Problem: XML files not saving
**Solution**:
1. Check directory permissions: `WEB-INF/data/resumes/`
2. Verify disk space available
3. Check Tomcat user has write access

#### Problem: PDF generation fails
**Solution**:
1. Verify PDFBox dependency in `WEB-INF/lib`
2. Check Java heap memory settings
3. Review error logs for specific PDFBox errors

#### Problem: Session timeout too short
**Solution**: Increase session timeout in `web.xml` (see Configuration)

---

## Post-Deployment Verification

### 1. Health Check

Access the application:
```
http://localhost:8080/resume-builder/
```

Expected: Dashboard or welcome page loads

### 2. Functional Tests

Perform these manual tests:

- [ ] **Create Resume**: Fill form and save
- [ ] **View Dashboard**: See resume list
- [ ] **Edit Resume**: Load and modify existing resume
- [ ] **Preview Resume**: View formatted preview
- [ ] **Export XML**: Download XML file
- [ ] **Export PDF**: Download PDF (all templates)
- [ ] **Delete Resume**: Remove resume with confirmation
- [ ] **Version Control**: Create resume version

### 3. Log Verification

Check Tomcat logs for errors:

```bash
# Windows
type "C:\Program Files\Apache\tomcat\logs\catalina.out"

# Linux
tail -f /path/to/tomcat/logs/catalina.out
```

Look for:
- Application startup messages
- No ERROR or SEVERE log entries
- Successful servlet initialization

### 4. Performance Check

- Page load time < 3 seconds
- PDF generation < 5 seconds
- No memory leaks (monitor with JConsole)

---

## Production Deployment Checklist

Before deploying to production:

- [ ] Run full test suite: `mvn test`
- [ ] Build production WAR: `mvn clean package`
- [ ] Backup existing deployment
- [ ] Configure production database (if applicable)
- [ ] Set appropriate session timeout
- [ ] Configure SSL/HTTPS
- [ ] Set up monitoring and logging
- [ ] Configure firewall rules
- [ ] Test backup and restore procedures
- [ ] Document rollback procedure
- [ ] Perform security audit
- [ ] Load testing
- [ ] Set up automated backups for XML data

---

## Quick Reference Commands

### Build Commands
```bash
# Clean build
mvn clean

# Compile only
mvn compile

# Run tests
mvn test

# Package WAR
mvn package

# Skip tests
mvn package -DskipTests

# Clean and package
mvn clean package
```

### Tomcat Commands (Windows)
```bash
# Start Tomcat
C:\Program Files\Apache\tomcat\bin\startup.bat

# Stop Tomcat
C:\Program Files\Apache\tomcat\bin\shutdown.bat

# View logs
type C:\Program Files\Apache\tomcat\logs\catalina.out
```

### Tomcat Commands (Linux)
```bash
# Start Tomcat
/path/to/tomcat/bin/startup.sh

# Stop Tomcat
/path/to/tomcat/bin/shutdown.sh

# View logs
tail -f /path/to/tomcat/logs/catalina.out
```

---

## Support and Maintenance

### Backup Strategy

1. **XML Data Files**:
   - Location: `webapps/resume-builder/WEB-INF/data/resumes/`
   - Frequency: Daily
   - Method: Copy to backup location

2. **Application WAR**:
   - Keep versioned copies of WAR files
   - Tag releases in version control

### Monitoring

Monitor these metrics:
- Application response time
- Error rate in logs
- Disk space for XML storage
- Memory usage
- Active sessions

### Updates

To update the application:
1. Build new WAR file
2. Stop Tomcat
3. Backup current deployment
4. Remove old `webapps/resume-builder` directory
5. Copy new WAR file
6. Start Tomcat
7. Verify deployment

---

## Additional Resources

- **Apache Tomcat Documentation**: https://tomcat.apache.org/tomcat-9.0-doc/
- **Maven Documentation**: https://maven.apache.org/guides/
- **Java Servlet Specification**: https://javaee.github.io/servlet-spec/
- **JAXB Documentation**: https://javaee.github.io/jaxb-v2/

---

## Contact and Support

For issues or questions:
- Check application logs first
- Review this deployment guide
- Consult Tomcat documentation
- Check project README.md for development setup

---

**Version**: 1.0.0  
**Last Updated**: November 8, 2025  
**Application**: Resume Builder
