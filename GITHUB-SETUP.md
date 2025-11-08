# Push Resume Builder to GitHub - Setup Guide

## Prerequisites

### 1. Install Git
- Download Git for Windows: https://git-scm.com/download/win
- Run the installer with default settings
- Verify installation: Open new command prompt and run `git --version`

### 2. Create GitHub Account (if you don't have one)
- Go to https://github.com
- Sign up for a free account

### 3. Create New Repository on GitHub
1. Log in to GitHub
2. Click the "+" icon in top right → "New repository"
3. Repository name: `resume-builder` (or your preferred name)
4. Description: "A web-based resume builder application using Java, Servlets, JSP, and XML"
5. Choose: **Public** or **Private**
6. **DO NOT** initialize with README, .gitignore, or license (we already have these)
7. Click "Create repository"

## Step-by-Step: Push Project to GitHub

### Step 1: Initialize Git Repository

Open Command Prompt or PowerShell in your project directory (`C:\resume builder`) and run:

```bash
git init
```

### Step 2: Configure Git (First Time Only)

Set your name and email (use your GitHub email):

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

### Step 3: Add All Files to Git

```bash
git add .
```

This stages all your project files for commit.

### Step 4: Create Initial Commit

```bash
git commit -m "Initial commit: Complete Resume Builder application with all features"
```

### Step 5: Add GitHub Remote

Replace `YOUR_USERNAME` and `REPO_NAME` with your actual GitHub username and repository name:

```bash
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git
```

Example:
```bash
git remote add origin https://github.com/johnsmith/resume-builder.git
```

### Step 6: Push to GitHub

For the first push:

```bash
git branch -M main
git push -u origin main
```

You'll be prompted to log in to GitHub. Use your GitHub credentials.

## Alternative: Using GitHub Desktop (Easier)

If you prefer a GUI:

1. **Download GitHub Desktop**: https://desktop.github.com/
2. **Install and sign in** with your GitHub account
3. **Add repository**:
   - File → Add Local Repository
   - Choose your project folder: `C:\resume builder`
   - Click "create a repository" if prompted
4. **Commit changes**:
   - Check all files in the left panel
   - Add commit message: "Initial commit: Complete Resume Builder application"
   - Click "Commit to main"
5. **Publish to GitHub**:
   - Click "Publish repository" button
   - Choose repository name and visibility
   - Click "Publish Repository"

## Verify Upload

After pushing, visit your GitHub repository URL:
```
https://github.com/YOUR_USERNAME/REPO_NAME
```

You should see all your project files!

## What Gets Uploaded

Your repository will include:

### Source Code
- `src/` - All Java source code and JSP files
- `pom.xml` - Maven configuration

### Documentation
- `README.md` - Project overview
- `DEPLOYMENT.md` - Complete deployment guide
- `QUICKSTART.md` - Quick start guide
- `DEPLOYMENT-CHECKLIST.md` - Deployment checklist
- `BUILD-WITHOUT-MAVEN.md` - Manual build guide
- `DEPLOYMENT-SUMMARY.md` - Documentation overview
- `DEPLOYMENT-PACKAGE-README.md` - Package details

### Scripts
- `verify-build.bat` - Windows build verification
- `verify-build.sh` - Linux/Mac build verification

### Configuration
- `.gitignore` - Git ignore rules
- `.kiro/` - Spec files (requirements, design, tasks)

### What's NOT Uploaded (per .gitignore)
- `target/` - Build artifacts (WAR file, compiled classes)
- `.idea/` - IDE settings
- `*.class` - Compiled Java files
- Generated resume XML files

## Common Issues and Solutions

### Issue: "Permission denied"
**Solution**: 
- Use HTTPS URL (not SSH) for the remote
- Or set up SSH keys: https://docs.github.com/en/authentication/connecting-to-github-with-ssh

### Issue: "Repository not found"
**Solution**: 
- Double-check the repository URL
- Ensure the repository exists on GitHub
- Verify you're logged in to the correct GitHub account

### Issue: "Failed to push"
**Solution**: 
- If repository has files, pull first: `git pull origin main --allow-unrelated-histories`
- Then push: `git push -u origin main`

### Issue: "Large files"
**Solution**: 
- Ensure `target/` directory is in `.gitignore`
- Remove large files: `git rm --cached target/*`

## Future Updates

After initial push, to update your GitHub repository:

```bash
# Stage changes
git add .

# Commit with message
git commit -m "Description of changes"

# Push to GitHub
git push
```

## Quick Command Reference

```bash
# Check status
git status

# See what changed
git diff

# View commit history
git log

# Create new branch
git checkout -b feature-name

# Switch branches
git checkout main

# Pull latest changes
git pull

# Push changes
git push
```

## Add Repository Badges (Optional)

After pushing, you can add badges to your README.md:

```markdown
![Java](https://img.shields.io/badge/Java-8+-orange)
![Maven](https://img.shields.io/badge/Maven-3.6+-blue)
![License](https://img.shields.io/badge/License-Educational-green)
```

## Set Up GitHub Pages (Optional)

To host documentation:
1. Go to repository Settings
2. Scroll to "Pages" section
3. Select source: main branch
4. Your docs will be available at: `https://YOUR_USERNAME.github.io/REPO_NAME/`

## Next Steps After Upload

1. **Add Topics**: On GitHub, add topics like `java`, `jsp`, `servlet`, `resume-builder`, `maven`
2. **Add Description**: Add the project description on GitHub
3. **Create Releases**: Tag versions for releases
4. **Enable Issues**: Allow others to report bugs
5. **Add License**: Consider adding a license file (MIT, Apache, etc.)

## Complete Command Sequence

Here's the complete sequence to copy-paste (update YOUR_USERNAME and REPO_NAME):

```bash
# Initialize repository
git init

# Configure Git (first time only)
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: Complete Resume Builder application with all features"

# Add remote (replace with your URL)
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git

# Push to GitHub
git branch -M main
git push -u origin main
```

## Support

- **Git Documentation**: https://git-scm.com/doc
- **GitHub Guides**: https://guides.github.com/
- **GitHub Desktop Help**: https://docs.github.com/en/desktop

---

**Ready to push?** Follow the steps above and your Resume Builder project will be on GitHub!
