# Resume Builder Application

A web-based resume builder application built with Java, Servlets, JSP, and XML that enables students and job seekers to create professional resumes.

## Features

- Personal information input with validation
- Education and work experience management
- Skills and certifications tracking
- Multiple resume templates (Classic, Modern, Creative)
- Export to XML and PDF formats
- Resume editing and version control
- Dashboard for managing multiple resumes
- Preview functionality

## Technology Stack

- **Backend**: Java 8+, Servlet API 4.0+
- **Frontend**: JSP 2.3+, HTML5, CSS3, JavaScript
- **XML Processing**: JAXB
- **PDF Generation**: Apache PDFBox
- **Build Tool**: Maven
- **Server**: Apache Tomcat 9.0+

## Project Structure

```
resume-builder/
├── src/
│   ├── main/
│   │   ├── java/com/resumebuilder/
│   │   │   ├── model/          # Domain objects
│   │   │   ├── dao/            # Data access layer
│   │   │   ├── service/        # Business logic
│   │   │   ├── servlet/        # Controllers
│   │   │   ├── util/           # Utility classes
│   │   │   └── exception/      # Custom exceptions
│   │   └── webapp/
│   │       ├── WEB-INF/
│   │       │   ├── web.xml
│   │       │   ├── data/resumes/  # XML storage
│   │       │   └── jsp/           # JSP pages
│   │       ├── css/
│   │       ├── js/
│   │       └── images/
│   └── test/java/              # Unit tests
├── pom.xml
└── README.md
```

## Prerequisites

- Java JDK 8 or higher
- Apache Maven 3.6+
- Apache Tomcat 9.0+

## Build and Run

### Quick Start

1. Clone the repository
2. Build the project:
   ```bash
   mvn clean package
   ```
3. Deploy the WAR file to Tomcat:
   - Copy `target/resume-builder.war` to `tomcat/webapps/`
4. Start Tomcat server
5. Access the application:
   ```
   http://localhost:8080/resume-builder/
   ```

### Detailed Instructions

For comprehensive deployment instructions, including:
- Maven installation guide
- Tomcat configuration
- Production deployment checklist
- Troubleshooting guide

See **[DEPLOYMENT.md](DEPLOYMENT.md)** for the complete deployment guide.

For a quick 5-minute setup, see **[QUICKSTART.md](QUICKSTART.md)**.

## Usage

1. **Create Resume**: Click "Create New Resume" from the dashboard
2. **Fill Information**: Enter personal details, education, experience, skills, etc.
3. **Select Template**: Choose from Classic, Modern, or Creative templates
4. **Preview**: Preview your resume before downloading
5. **Export**: Download as XML or PDF format
6. **Manage**: Edit, create versions, or delete resumes from the dashboard

## Deployment Documentation

This project includes comprehensive deployment documentation:

- **[DEPLOYMENT-SUMMARY.md](DEPLOYMENT-SUMMARY.md)** - Overview of all deployment resources
- **[DEPLOYMENT.md](DEPLOYMENT.md)** - Complete deployment guide
- **[QUICKSTART.md](QUICKSTART.md)** - 5-minute quick start
- **[DEPLOYMENT-CHECKLIST.md](DEPLOYMENT-CHECKLIST.md)** - Step-by-step checklist
- **[BUILD-WITHOUT-MAVEN.md](BUILD-WITHOUT-MAVEN.md)** - Manual build instructions

## License

This project is for educational purposes.
