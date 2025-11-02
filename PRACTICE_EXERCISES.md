# 🎯 **Hands-On Git Practice Exercises**

> **Practice these exercises in order to build confidence with Git and GitHub workflows**

---

## 📋 **Your Current Situation**

Right now, you're on branch `simplified-beginner-friendly` and you have uncommitted changes to:
- `QUICK_REFERENCE.md`
- `README.md`
- `variables.tf`

Let's use this as a learning opportunity!

---

## 🎓 **Exercise 1: Understanding Your Current State**

### **Step 1: See what's changed**
```bash
git status
```

**What this shows:**
- Current branch: `simplified-beginner-friendly`
- Files modified but not staged
- Files staged for commit (if any)

### **Step 2: See actual changes**
```bash
# See changes in one file
git diff variables.tf

# See all changes
git diff
```

**What the output means:**
- Lines starting with `-` = removed
- Lines starting with `+` = added
- No `-` or `+` = unchanged (context)

### **Step 3: See commit history**
```bash
git log --oneline -10
```

**What this shows:**
- Last 10 commits
- Each has a unique hash (like `a1b2c3d`)
- Commit messages

---

## 🎓 **Exercise 2: Practice Staging and Committing**

### **Scenario**: You've made changes and want to save them

### **Step 1: Stage your changes**
```bash
# Option A: Stage specific file
git add variables.tf

# Option B: Stage all changes
git add .

# Check what's staged
git status
```
**Notice**: Files move from red "Changes not staged" to green "Changes to be committed"

### **Step 2: Commit your changes**
```bash
git commit -m "Update: Add new variables configuration"
```

**Commit message tips:**
- Be descriptive: "Add variables" ❌ → "Add CloudFront distribution variables" ✅
- Start with action: Add, Fix, Update, Remove
- Keep first line under 50 characters if possible

### **Step 3: See your commit**
```bash
git log --oneline -1
```

---

## 🎓 **Exercise 3: Practice Branch Workflow**

### **Scenario**: You need to work on a new feature

### **Step 1: Create a practice branch**
```bash
# First, commit or stash your current changes
git add .
git commit -m "WIP: Save current progress"

# Create new branch
git checkout -b practice/my-first-feature
```

### **Step 2: Make a change**
```bash
# Create a test file
echo "# Practice File" > practice-feature.md

# Or edit an existing file
# Add a comment somewhere in main.tf
```

### **Step 3: Commit on your branch**
```bash
git add .
git commit -m "Practice: Add test file"
```

### **Step 4: See the difference**
```bash
# Switch to main branch
git checkout main

# Check if practice-feature.md exists
ls practice-feature.md  # It shouldn't!

# Switch back
git checkout practice/my-first-feature
ls practice-feature.md  # It's back!
```

**Key Learning**: Each branch has its own version of files!

---

## 🎓 **Exercise 4: Practice Push and Pull Request**

### **Step 1: Push your branch**
```bash
# Make sure you're on your branch
git checkout practice/my-first-feature

# Push to GitHub
git push -u origin practice/my-first-feature
```

**First time pushing a branch**: Use `-u` to set upstream (tracks remote branch)

### **Step 2: Create a Pull Request**
1. Go to: https://github.com/sri2729/aws-terraform-learning
2. You'll see a yellow banner: "practice/my-first-feature had recent pushes"
3. Click **"Compare & pull request"**
4. Fill in:
   - **Title**: "Practice: Add test feature file"
   - **Description**: "This is a practice PR to learn the workflow"
5. Click **"Create pull request"**

### **Step 3: View your PR**
- See the changes you made
- See the commit history
- Add comments if you want

### **Step 4: Merge your practice PR**
1. Click **"Merge pull request"**
2. Click **"Confirm merge"**
3. Your code is now in main!

### **Step 5: Clean up locally**
```bash
# Get the merged code
git checkout main
git pull origin main

# Delete your practice branch
git branch -d practice/my-first-feature

# Delete remote branch (optional)
git push origin --delete practice/my-first-feature
```

---

## 🎓 **Exercise 5: Practice Pulling Updates**

### **Scenario**: Someone else merged code while you were working

### **Step 1: Simulate someone else's changes**
```bash
# On main branch
git checkout main

# Make a change
echo "# Updated by team" >> README.md
git add README.md
git commit -m "Team update: Add note to README"
git push origin main
```

### **Step 2: Update your branch**
```bash
# Switch to your feature branch
git checkout practice/my-first-feature

# Get the latest from main
git pull origin main
# OR merge main into your branch
git merge main
```

**What happens:**
- Git tries to merge changes
- If no conflicts, it succeeds automatically
- If conflicts, you need to resolve them (see Exercise 6)

---

## 🎓 **Exercise 6: Practice Resolving Conflicts**

### **Scenario**: You and someone else edited the same line

### **Step 1: Create a conflict**
```bash
# On main branch
git checkout main
echo "// Main branch edit" >> main.tf
git add main.tf
git commit -m "Edit on main"
git push origin main
```

### **Step 2: Edit same place on your branch**
```bash
# On your branch
git checkout practice/my-first-feature
echo "// Feature branch edit" >> main.tf
git add main.tf
git commit -m "Edit on feature branch"
```

### **Step 3: Try to merge**
```bash
git merge main
```

**Expected**: You'll see a conflict message!

### **Step 4: Resolve the conflict**
```bash
# See which files have conflicts
git status

# Open the file (main.tf)
# Look for conflict markers:
# <<<<<<< HEAD
# // Feature branch edit
# =======
# // Main branch edit
# >>>>>>> main
```

### **Step 5: Edit to resolve**
```bash
# Open main.tf in your editor
# Remove the conflict markers
# Decide what to keep:
# Option A: Keep both
echo "// Feature branch edit" >> main.tf
echo "// Main branch edit" >> main.tf

# Option B: Keep one
# Just keep the one you want
```

### **Step 6: Complete the merge**
```bash
# Stage the resolved file
git add main.tf

# Complete the merge
git commit -m "Resolve merge conflict in main.tf"
```

---

## 🎓 **Exercise 7: Practice Undoing Changes**

### **Scenario 1: Undo uncommitted changes**
```bash
# Make a change
echo "test" >> test-file.txt

# Undo it (before staging)
git restore test-file.txt
```

### **Scenario 2: Unstage a file**
```bash
# Stage a file
git add test-file.txt

# Unstage it (but keep changes)
git restore --staged test-file.txt
```

### **Scenario 3: Change last commit message**
```bash
git commit --amend -m "New commit message"
```

### **Scenario 4: Undo last commit (keep changes)**
```bash
git reset --soft HEAD~1
# Changes are still staged, ready to commit again
```

### **Scenario 5: Save work temporarily**
```bash
# You have uncommitted changes but need to switch branches
git stash

# Do other work
git checkout other-branch
# ... work ...

# Come back and restore
git checkout your-branch
git stash pop
```

---

## 🎓 **Exercise 8: Complete Real Workflow**

### **Full Scenario: Add a new feature**

#### **Day 1: Start**
```bash
# Get latest code
git checkout main
git pull origin main

# Create feature branch
git checkout -b feature/add-s3-bucket
```

#### **Day 1: Work**
```bash
# Make changes
# Edit files, test, etc.

# Commit progress
git add .
git commit -m "WIP: Add S3 bucket configuration"
git push origin feature/add-s3-bucket
```

#### **Day 2: Continue**
```bash
# Switch to your branch
git checkout feature/add-s3-bucket

# Get any updates from main
git pull origin main  # In case main changed

# Continue working...
git add .
git commit -m "Complete: Add S3 bucket with encryption"
git push origin feature/add-s3-bucket
```

#### **Day 2: Finish**
```bash
# Final commit
git add .
git commit -m "Feature: Add S3 bucket with encryption and versioning"
git push origin feature/add-s3-bucket

# Create PR on GitHub
```

#### **Day 3: Address Feedback**
```bash
# Reviewer asks for changes
git checkout feature/add-s3-bucket

# Make requested changes
# Edit files...

# Commit fixes
git add .
git commit -m "Address PR feedback: Fix bucket naming"
git push origin feature/add-s3-bucket

# PR updates automatically!
```

#### **Day 3: After Merge**
```bash
# PR was approved and merged
git checkout main
git pull origin main  # Get your merged code

# Clean up
git branch -d feature/add-s3-bucket
```

---

## 🎯 **Practice Checklist**

Complete these to master Git:

- [ ] Understand `git status` output
- [ ] Stage and commit changes
- [ ] Create and switch branches
- [ ] Push a branch to GitHub
- [ ] Create a Pull Request
- [ ] Merge a PR on GitHub
- [ ] Pull latest changes from main
- [ ] Resolve a merge conflict
- [ ] Undo uncommitted changes
- [ ] Use `git stash` to save work
- [ ] Delete branches (local and remote)

---

## 💡 **Tips for Success**

1. **Practice Daily**: Use Git even for small personal projects
2. **Make Mistakes**: Try things, break them, fix them - that's learning!
3. **Read Messages**: Git's error messages are actually helpful
4. **Ask Questions**: Your team expects you to ask!
5. **Use `--help`**: `git command --help` shows documentation

---

## 🚨 **Common Mistakes & Fixes**

### **Mistake: Committed to main instead of feature branch**
```bash
# Find your commit
git log --oneline -5

# Create correct branch from that commit
git checkout -b feature/correct-branch

# Reset main
git checkout main
git reset --hard HEAD~1  # Careful! This removes commit from main
```

### **Mistake: Forgot to pull before pushing**
```bash
git pull origin main
# Resolve conflicts if any
git push origin your-branch
```

### **Mistake: Pushed sensitive info (passwords, keys)**
```bash
# Remove from history (complex, ask senior dev for help)
# Or rotate your credentials immediately!
```

---

## 🎉 **You're Ready!**

Once you complete these exercises, you'll be comfortable with:
- ✅ Daily Git workflow
- ✅ Creating and managing branches
- ✅ Making commits and pushing code
- ✅ Creating and managing Pull Requests
- ✅ Handling conflicts
- ✅ Working with a team

**Remember**: Everyone makes mistakes with Git. That's normal! The important thing is knowing how to fix them. 🚀

