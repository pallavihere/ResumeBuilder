# How to Upload Resume Builder to GitHub - Simple Guide

## Method 1: Using GitHub Website (Easiest - No Installation Required!)

This is the simplest way if you don't want to install anything.

### Step 1: Create a New Repository on GitHub

1. Go to https://github.com and log in with username: **pallavihere**
2. Click the **"+"** button in the top-right corner
3. Click **"New repository"**
4. Fill in:
   - Repository name: `resume-builder`
   - Description: `A web-based resume builder application using Java, Servlets, JSP, and XML`
   - Choose **Public** (or Private if you prefer)
   - **DO NOT** check "Initialize this repository with a README"
5. Click **"Create repository"**

### Step 2: Upload Files via Web Interface

1. On the new repository page, click **"uploading an existing file"** link
2. **Drag and drop** your entire project folder OR click **"choose your files"**
3. Select ALL files from your `C:\resume builder` folder
4. In the commit message box, type: `Initial commit: Complete Resume Builder application`
5. Click **"Commit changes"**

**Note**: GitHub web upload has a file limit. If you have too many files, use Method 2 below.

---

## Method 2: Using GitHub Desktop (Recommended - Easy GUI)

### Step 1: Download and Install GitHub Desktop

1. Go to https://desktop.github.com/
2. Click **"Download for Windows"**
3. Run the installer
4. Sign in with:
   - Username: **pallavihere**
   - Password: (your password)

### Step 2: Add Your Project

1. In GitHub Desktop, click **"File"** → **"Add Local Repository"**
2. Click **"Choose..."** and select your folder: `C:\resume builder`
3. If it says "This directory does not appear to be a Git repository", click **"create a repository"**
4. Click **"Create Repository"**

### Step 3: Commit Your Files

1. You'll see all your files listed on the left side
2. Make sure all files are checked ✓
3. In the bottom-left corner, in the "Summary" box, type:
   ```
   Initial commit: Complete Resume Builder application
   ```
4. Click the blue **"Commit to main"** button

### Step 4: Publish to GitHub

1. Click the **"Publish repository"** button at the top
2. In the dialog:
   - Name: `resume-builder`
   - Description: `A web-based resume builder application using Java, Servlets, JSP, and XML`
   - Uncheck "Keep this code private" if you want it public
3. Click **"Publish Repository"**

**Done!** Your project is now on GitHub at: `https://github.com/pallavihere/resume-builder`

---

## Method 3: Using Git Command Line (For Advanced Users)

### Step 1: Install Git

1. Download Git from: https://git-scm.com/download/win
2. Run the installer (use default settings)
3. Restart your computer

### Step 2: Open Command Prompt

1. Press `Windows Key + R`
2. Type `cmd` and press Enter
3. Navigate to your project:
   ```
   cd "C:\resume builder"
   ```

### Step 3: Run Git Commands

Copy and paste these commands one by one:

```bash
git init
```

```bash
git config user.name "pallavihere"
```

```bash
git config user.email "your-email@example.com"
```

```bash
git add .
```

```bash
git commit -m "Initial commit: Complete Resume Builder application"
```

### Step 4: Create Repository on GitHub

1. Go to https://github.com/new
2. Repository name: `resume-builder`
3. Click "Create repository"
4. Copy the repository URL (it will look like: `https://github.com/pallavihere/resume-builder.git`)

### Step 5: Push to GitHub

Replace the URL below with your actual repository URL:

```bash
git remote add origin https://github.com/pallavihere/resume-builder.git
```

```bash
git branch -M main
```

```bash
git push -u origin main
```

When prompted, enter your GitHub username and password.

---

## After Upload - Verify Your Project

1. Go to: `https://github.com/pallavihere/resume-builder`
2. You should see all your files!
3. The README.md will be displayed on the main page

---

## What Will Be Uploaded

Your repository will include:

✅ All source code (`src/` folder)  
✅ Maven configuration (`pom.xml`)  
✅ Documentation files (README.md, DEPLOYMENT.md, etc.)  
✅ Build scripts (verify-build.bat, verify-build.sh)  
✅ Spec files (.kiro/specs/)  
✅ Configuration files (web.xml, .gitignore)  

❌ Build artifacts (target/ folder - excluded by .gitignore)  
❌ IDE settings  
❌ Compiled .class files  

---

## Troubleshooting

### Problem: "File size too large" on web upload
**Solution**: Use Method 2 (GitHub Desktop) instead

### Problem: "Repository already exists"
**Solution**: 
- Go to https://github.com/pallavihere/resume-builder
- Click Settings → Scroll down → Delete repository
- Try again

### Problem: GitHub Desktop won't sign in
**Solution**: 
- Make sure you're using the correct username: **pallavihere**
- Try resetting your password on GitHub if needed

### Problem: Git commands not recognized
**Solution**: 
- Restart your computer after installing Git
- Or use Method 2 (GitHub Desktop) instead

---

## My Recommendation

**Use Method 2 (GitHub Desktop)** - It's the easiest and most reliable method:

1. Download GitHub Desktop
2. Sign in
3. Add your project folder
4. Click "Publish repository"
5. Done!

Takes less than 5 minutes! 🚀

---

## After Uploading

Once your project is on GitHub, you can:

- Share the link with others: `https://github.com/pallavihere/resume-builder`
- Clone it on other computers
- Collaborate with others
- Track changes over time
- Show it on your resume/portfolio

---

**Need help?** Let me know which method you want to use and I can provide more specific guidance!
