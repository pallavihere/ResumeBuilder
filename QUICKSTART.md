# Resume Builder - Quick Start Guide

## For Users With Maven Installed

### Build and Deploy in 5 Minutes

#### Step 1: Build the Application
```bash
mvn clean package
```

#### Step 2: Verify WAR File
```bash
# Windows
dir target\resume-builder.war

# Linux/Mac
ls -lh target/resume-builder.war
```

#### Step 3: Deploy to Tomcat
```bash
# Copy WAR to Tomcat webapps directory
# Windows
copy target\resume-builder.war "C:\Program Files\Apache\tomcat\webapps\"

# Linux/Mac
cp target/resume-builder.war /path/to/tomcat/webapps/
```

#### Step 4: Start Tomcat
```bash
# Windows
cd C:\Program Files\Apache\tomcat\bin
startup.bat

# Linux/Mac
/path/to/tomcat/bin/startup.sh
```

#### Step 5: Access Application
Open browser and navigate to:
```
http://localhost:8080/resume-builder/
```

---

## For Users Without Maven

### Option 1: Install Maven
See [DEPLOYMENT.md](DEPLOYMENT.md#maven-installation-steps-windows) for detailed installation instructions.

### Option 2: Use Pre-built WAR
If a pre-built WAR file is provided:
1. Skip the build step
2. Copy the provided `resume-builder.war` to Tomcat webapps
3. Start Tomcat
4. Access the application

---

## Verify Deployment

After deployment, test these features:

1. **Dashboard**: http://localhost:8080/resume-builder/dashboard
2. **Create Resume**: Click "Create New Resume"
3. **Fill Form**: Enter sample data
4. **Save**: Submit the form
5. **Export**: Download as PDF or XML

---

## Troubleshooting

### Maven Not Found
```bash
# Check if Maven is installed
mvn -version

# If not found, install Maven (see DEPLOYMENT.md)
```

### Build Fails
```bash
# Clean and rebuild
mvn clean package

# Skip tests if needed
mvn package -DskipTests
```

### Application Not Loading
1. Check Tomcat is running
2. Verify WAR was deployed: Check `webapps/resume-builder` directory exists
3. Check logs: `tomcat/logs/catalina.out`

---

## Next Steps

- Read [DEPLOYMENT.md](DEPLOYMENT.md) for comprehensive deployment guide
- Read [README.md](README.md) for development setup
- Configure application settings (see DEPLOYMENT.md Configuration section)

---

**Need Help?** See [DEPLOYMENT.md](DEPLOYMENT.md#troubleshooting) for detailed troubleshooting guide.
