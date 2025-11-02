# 🎓 **Complete Git & GitHub Workflow Guide for Beginners**

> **A beginner-friendly guide to understanding Git, GitHub, and professional software development workflows**

---

## 📚 **Table of Contents**

1. [What is Git?](#what-is-git)
2. [Key Concepts Explained](#key-concepts-explained)
3. [Complete Workflow (Step-by-Step)](#complete-workflow-step-by-step)
4. [Common Git Commands](#common-git-commands)
5. [Practice Exercises](#practice-exercises)
6. [Real-World Scenarios](#real-world-scenarios)
7. [Troubleshooting](#troubleshooting)

---

## 🤔 **What is Git?**

**Git** is a **version control system** - think of it as a "time machine" for your code. It helps you:
- Track changes to your code over time
- Work on code with multiple people without conflicts
- Save "snapshots" (commits) of your work
- Go back to previous versions if something breaks

**GitHub** is a website where you can store your Git repositories online so others can access them.

---

## 🔑 **Key Concepts Explained**

### 1. **Repository (Repo)**
- **What it is**: A folder/project that Git is tracking
- **Your example**: Your `aws-terraform-learning` folder is a repository
- **Think of it as**: A project folder that Git watches

### 2. **Branch**
- **What it is**: A separate line of development. Like a parallel universe for your code.
- **Main/Master branch**: The primary branch - usually the "production" or "stable" version
- **Feature branch**: A branch where you work on new features (like `simplified-beginner-friendly`)
- **Why use branches**: So you don't break the main code while working on new features

### 3. **Clone**
- **What it is**: Copying a repository from GitHub to your local computer
- **When you do it**: First time setting up a project on your computer
- **Command**: `git clone <repository-url>`
- **Example**: 
  ```bash
  git clone https://github.com/sri2729/aws-terraform-learning.git
  ```

### 4. **Local vs Remote**
- **Local**: The code on YOUR computer
- **Remote**: The code on GitHub (online)
- **Why both**: You work locally, then "push" changes to the remote when ready

### 5. **Commit**
- **What it is**: A saved snapshot of your code at a point in time
- **Local commit**: Saving changes on YOUR computer (not yet on GitHub)
- **Think of it as**: Taking a photo of your code and saving it with a message
- **Command**: `git commit -m "your message"`

### 6. **Pull Request (PR)**
- **What it is**: Asking your team to review and merge your code changes
- **Process**:
  1. You finish your work on a branch
  2. You push it to GitHub
  3. You create a "Pull Request" (PR)
  4. Team reviews your code
  5. If approved, code gets merged into main branch
- **Why important**: Ensures code quality and team awareness

### 7. **Push**
- **What it is**: Uploading your local commits to GitHub
- **When you do it**: After making commits locally, you push to share with others
- **Command**: `git push origin <branch-name>`

### 8. **Pull**
- **What it is**: Downloading the latest changes from GitHub to your local computer
- **When you do it**: Before starting work, or when teammates make changes
- **Command**: `git pull origin <branch-name>`

### 9. **Staging Area**
- **What it is**: A "waiting room" for changes before committing
- **Process**: `git add` → `git commit` → `git push`
- **Why**: Lets you choose which changes to commit together

### 10. **Merge**
- **What it is**: Combining changes from one branch into another
- **Example**: Merging your feature branch into main branch
- **Usually done**: Via Pull Request (not directly)

---

## 🔄 **Complete Workflow (Step-by-Step)**

### **Scenario: You're assigned a new feature**

#### **Step 1: Get the latest code**
```bash
# Navigate to your project
cd aws-terraform-learning

# Get latest changes from main branch
git checkout main              # Switch to main branch
git pull origin main          # Download latest changes
```

#### **Step 2: Create your feature branch**
```bash
# Create and switch to a new branch
git checkout -b feature/my-new-feature

# Or (newer Git syntax)
git switch -c feature/my-new-feature
```

**Branch naming conventions:**
- `feature/add-login-button`
- `bugfix/fix-contact-form`
- `update/improve-readme`

#### **Step 3: Make your code changes**
- Edit files using your code editor
- Test your changes
- Save your files

#### **Step 4: Check what changed**
```bash
# See what files you modified
git status

# See the actual changes
git diff
```

#### **Step 5: Stage your changes**
```bash
# Add specific files
git add file1.tf file2.tf

# Or add all changes
git add .

# Check what's staged
git status
```

#### **Step 6: Commit your changes**
```bash
# Commit with a descriptive message
git commit -m "Add new S3 bucket configuration"

# Good commit messages:
# - "Fix: Resolve CloudFront caching issue"
# - "Feature: Add visitor counter to homepage"
# - "Update: Improve documentation in README"
```

#### **Step 7: Push to GitHub**
```bash
# Push your branch to GitHub
git push origin feature/my-new-feature
```

#### **Step 8: Create Pull Request (PR)**
1. Go to your GitHub repository
2. You'll see a yellow banner: "feature/my-new-feature had recent pushes"
3. Click "Compare & pull request"
4. Fill in:
   - **Title**: Clear description (e.g., "Add S3 bucket for backups")
   - **Description**: Explain what you did and why
5. Add reviewers (your team members)
6. Click "Create pull request"

#### **Step 9: Address feedback**
- Team members review your code
- They might request changes (comments)
- Make changes → commit → push (updates the PR automatically)

#### **Step 10: Merge**
- Once approved, click "Merge pull request"
- Your code is now in the main branch!
- Delete the feature branch (GitHub prompts you)

#### **Step 11: Clean up locally**
```bash
# Switch back to main
git checkout main

# Get the merged changes
git pull origin main

# Delete your local feature branch
git branch -d feature/my-new-feature
```

---

## 💻 **Common Git Commands**

### **Basic Commands**

```bash
# Check Git status (what's changed?)
git status

# See changes in files
git diff

# Add files to staging
git add .                    # Add all changes
git add filename.txt         # Add specific file

# Commit changes
git commit -m "Your message"

# Push to GitHub
git push origin branch-name

# Pull from GitHub
git pull origin branch-name
```

### **Branch Commands**

```bash
# List all branches
git branch

# Create new branch
git checkout -b new-branch-name

# Switch to branch
git checkout branch-name
# OR (newer syntax)
git switch branch-name

# Delete branch
git branch -d branch-name
```

### **Remote Commands**

```bash
# See remote repositories
git remote -v

# Add remote repository
git remote add origin <url>

# Fetch changes (without merging)
git fetch origin

# Push branch to remote
git push -u origin branch-name  # -u sets upstream
```

### **Information Commands**

```bash
# View commit history
git log

# View commit history (compact)
git log --oneline

# See who changed what
git blame filename.txt

# View a specific commit
git show commit-hash
```

### **Undo Commands**

```bash
# Discard changes in working directory
git restore filename.txt

# Unstage files (keep changes)
git restore --staged filename.txt

# Undo last commit (keep changes)
git reset --soft HEAD~1

# Revert a commit (creates new commit)
git revert commit-hash
```

---

## 🎯 **Practice Exercises**

### **Exercise 1: Understanding Your Current State**

Let's check what you have right now:

```bash
# 1. Check current branch
git branch

# 2. See what files changed
git status

# 3. See the actual changes
git diff

# 4. Check commit history
git log --oneline -10
```

### **Exercise 2: Make a Test Commit**

```bash
# 1. Create a test branch
git checkout -b practice/test-branch

# 2. Make a small change (edit README.md)
# Add a line like "<!-- Practice edit -->" somewhere

# 3. Check status
git status

# 4. Stage the change
git add README.md

# 5. Commit it
git commit -m "Practice: Add test comment to README"

# 6. Push to GitHub
git push origin practice/test-branch

# 7. Go to GitHub and create a PR (just for practice)
# 8. Don't merge it yet!
```

### **Exercise 3: Practice Branch Workflow**

```bash
# 1. Go back to main
git checkout main

# 2. Create new branch
git checkout -b practice/add-documentation

# 3. Create a new file
echo "# Practice File" > practice.md

# 4. Add and commit
git add practice.md
git commit -m "Practice: Add practice.md file"

# 5. Push
git push origin practice/add-documentation

# 6. Switch back to main (practice.md won't be here!)
git checkout main
ls  # Notice practice.md is gone

# 7. Switch back to your branch
git checkout practice/add-documentation
ls  # practice.md is back!
```

### **Exercise 4: Resolve Merge Conflicts (Advanced)**

```bash
# 1. On main branch, edit a file
git checkout main
# Edit main.tf and add "// Main branch edit" somewhere

# 2. Commit and push
git add main.tf
git commit -m "Edit on main branch"
git push origin main

# 3. Switch to your feature branch
git checkout practice/add-documentation

# 4. Edit the SAME file in the SAME place
# Edit main.tf and add "// Feature branch edit" in same location

# 5. Commit
git add main.tf
git commit -m "Edit on feature branch"

# 6. Try to merge main into your branch
git merge main
# This will create a conflict!

# 7. Open the file and look for conflict markers:
# <<<<<<< HEAD
# Your changes
# =======
# Their changes
# >>>>>>> main

# 8. Edit to resolve (choose what to keep)
# 9. Add resolved file
git add main.tf

# 10. Complete the merge
git commit -m "Resolve merge conflict"
```

---

## 🌍 **Real-World Scenarios**

### **Scenario 1: Starting Work in the Morning**

```bash
# Daily routine when starting work
cd aws-terraform-learning
git checkout main
git pull origin main              # Get latest code
git checkout -b feature/my-task  # Create your branch
# Start coding...
```

### **Scenario 2: Your PR Got Feedback**

```bash
# 1. Switch to your branch
git checkout feature/my-task

# 2. Make the requested changes
# Edit files...

# 3. Commit changes
git add .
git commit -m "Address PR feedback: Fix variable naming"

# 4. Push (updates the PR automatically)
git push origin feature/my-task

# PR on GitHub updates automatically!
```

### **Scenario 3: Someone Else Merged Their Code**

```bash
# 1. Switch to main
git checkout main

# 2. Pull latest changes
git pull origin main

# 3. Switch back to your branch
git checkout feature/my-task

# 4. Merge main into your branch (get their changes)
git merge main

# If conflicts occur, resolve them (see Exercise 4)
```

### **Scenario 4: You Made a Mistake**

```bash
# Undo uncommitted changes
git restore filename.txt

# Undo staging
git restore --staged filename.txt

# Change last commit message
git commit --amend -m "New message"

# Oops, committed to wrong branch?
git log --oneline -5  # Find commit hash
git checkout correct-branch
git cherry-pick commit-hash  # Move commit to correct branch
```

---

## 🚨 **Troubleshooting**

### **Problem: "Your branch is behind 'origin/main'"**
```bash
git checkout main
git pull origin main
git checkout your-branch
git merge main  # Or rebase
```

### **Problem: "Please commit your changes or stash them"**
```bash
# Option 1: Commit your changes
git add .
git commit -m "WIP: Save current work"

# Option 2: Stash (save temporarily)
git stash
# Do your work...
git stash pop  # Restore your changes
```

### **Problem: Merge Conflict**
```bash
# 1. See which files have conflicts
git status

# 2. Open files, find conflict markers (<<<<<<<)
# 3. Edit to resolve
# 4. Stage resolved files
git add resolved-file.txt

# 5. Complete merge
git commit
```

### **Problem: "Permission denied" or "Authentication failed"**
- You need to authenticate with GitHub
- Options:
  - Personal Access Token (PAT)
  - SSH keys
  - GitHub CLI (`gh auth login`)

---

## 📋 **Daily Workflow Checklist**

### **Starting Work:**
- [ ] `git checkout main`
- [ ] `git pull origin main`
- [ ] `git checkout -b feature/your-task`

### **During Work:**
- [ ] Make changes
- [ ] `git status` (check changes)
- [ ] `git add .` (stage changes)
- [ ] `git commit -m "descriptive message"` (save locally)

### **End of Day:**
- [ ] `git push origin feature/your-task`
- [ ] Create PR on GitHub (if ready)
- [ ] Or continue tomorrow...

### **After PR Approved:**
- [ ] PR merged on GitHub
- [ ] `git checkout main`
- [ ] `git pull origin main`
- [ ] `git branch -d feature/your-task` (delete local branch)

---

## 🎓 **Important Concepts Summary**

| Term | What It Means | When You Use It |
|------|---------------|-----------------|
| **Clone** | Copy repo from GitHub to your computer | First time setting up project |
| **Branch** | Separate workspace for your changes | Starting new feature/fix |
| **Commit** | Save snapshot of your code | After making changes |
| **Push** | Upload commits to GitHub | Share your work with team |
| **Pull** | Download latest code from GitHub | Starting work / getting updates |
| **PR (Pull Request)** | Request to merge your code | When your feature is ready |
| **Merge** | Combine code from branches | After PR is approved |
| **Staging** | Select what to commit | Before committing |

---

## 💡 **Best Practices**

1. **Commit Often**: Small, logical commits are better than huge ones
2. **Write Good Messages**: "Fix bug" is bad. "Fix: Contact form email validation" is good.
3. **Pull Before Push**: Always get latest code before pushing
4. **Branch Naming**: Use clear names (`feature/`, `bugfix/`, `update/`)
5. **Don't Commit Secrets**: Never commit passwords, API keys, etc.
6. **Review Before PR**: Test your code before creating PR
7. **Keep Branches Small**: One feature per branch
8. **Communicate**: Ask questions if stuck!

---

## 🔗 **Additional Resources**

- **Git Official Docs**: https://git-scm.com/doc
- **GitHub Guides**: https://guides.github.com/
- **Interactive Learning**: https://learngitbranching.js.org/
- **Git Cheat Sheet**: https://education.github.com/git-cheat-sheet-education.pdf

---

## ✅ **Next Steps for Practice**

1. Complete the exercises above
2. Try creating a test repository on GitHub
3. Practice the daily workflow checklist
4. Ask your team members questions!
5. Watch your teammates' PRs to learn

---

**Remember**: Everyone was a beginner once. Don't be afraid to ask questions! 🚀

