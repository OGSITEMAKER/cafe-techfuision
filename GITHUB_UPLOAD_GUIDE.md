# How to Upload This Project to GitHub

> ⚠️ **DO NOT use GitHub's web drag-and-drop upload!** It has a 100 file limit and will fail because this project has 23,000+ files in `node_modules`. You MUST use Git command line (which properly ignores `node_modules` via `.gitignore`).

> ⚠️ **Git is NOT currently installed** on this system. Follow the steps below to install it and upload your project.

---

## Why GitHub Web Upload Fails

Your project has **23,255 total files**, but **23,155 of them are inside `node_modules/`** (dependencies downloaded by npm). The `.gitignore` file is already configured to exclude `node_modules/`, so when you use **Git command line**, only your actual source code files (~100 files) get uploaded.

**GitHub's web drag-and-drop upload does NOT respect `.gitignore`** and has a hard 100-file limit — that's why it fails. Using Git properly is the only correct way.

---

## Step 1: Install Git

Download and install Git for Windows:

**Download:** https://git-scm.com/download/win

**During installation, keep these default options:**
- ✅ "Git from the command line and also from 3rd-party software"
- ✅ "Use the OpenSSL library"
- ✅ "Checkout Windows-style, commit Unix-style line endings"
- ✅ "Use Windows' default console window"

**After installation:** Restart VS Code or your terminal.

---

## Step 2: Create a GitHub Repository

1. Go to **https://github.com/new**
2. Enter a **Repository name** (e.g., `cafe-techfuision`)
3. Choose **Public** or **Private**
4. **DO NOT** initialize with README, .gitignore, or license (we already have these)
5. Click **Create repository**
6. Copy the repository URL (e.g., `https://github.com/yourusername/cafe-techfuision.git`)

---

## Step 3: Upload the Project

### Option A: Run the Automated Script

After installing Git and restarting VS Code, double-click or run:

```bash
push-to-github.bat
```

Paste your GitHub repository URL when prompted.

### Option B: Run Commands Manually

After installing Git and restarting VS Code, run these commands one by one:

```bash
git init
git add .
git commit -m "Initial commit: Cafe TechFuision project"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git
git push -u origin main
```

**Replace:**
- `YOUR_USERNAME` → your actual GitHub username
- `YOUR_REPO_NAME` → your actual repository name

---

## Authentication Note

When pushing for the first time, GitHub will ask for your credentials.

**DO NOT use your GitHub password.** Instead, use a **Personal Access Token**:

1. Go to: https://github.com/settings/tokens
2. Click **Generate new token (classic)**
3. Give it a name like "Cafe TechFuision"
4. Check the **`repo`** scope (full control of private repositories)
5. Click **Generate token**
6. Copy the token and use it as your **password** when prompted

---

## Step 4: Verify

After pushing successfully, visit your GitHub repository URL in the browser to confirm all files are uploaded.

---

## Quick Reference

| Task | Command |
|------|---------|
| Check Git version | `git --version` |
| Check repository status | `git status` |
| See commit history | `git log --oneline` |
| Push updates later | `git push` |

---

## Already Have Git Installed?

If you have Git installed on another system, you can simply run:

```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin <your-repo-url>
git push -u origin main
```

