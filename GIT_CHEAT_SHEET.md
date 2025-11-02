# 🚀 **Git Quick Reference Cheat Sheet**

## 📥 **Getting Started**

```bash
# Clone a repository
git clone https://github.com/username/repo.git
cd repo

# Check status
git status

# See what changed
git diff
```

## 🌿 **Branch Management**

```bash
# Create and switch to new branch
git checkout -b feature/my-feature
# OR (newer)
git switch -c feature/my-feature

# List branches
git branch

# Switch branch
git checkout branch-name
git switch branch-name

# Delete branch (local)
git branch -d branch-name

# Delete branch (remote)
git push origin --delete branch-name
```

## 📝 **Making Changes**

```bash
# Stage files
git add filename.txt          # Specific file
git add .                     # All changes

# Commit
git commit -m "Your message"

# Push to GitHub
git push origin branch-name

# Push for first time (set upstream)
git push -u origin branch-name
```

## 🔄 **Syncing with Remote**

```bash
# Get latest changes
git pull origin main

# Fetch (without merging)
git fetch origin

# Push your changes
git push origin branch-name
```

## 📊 **Viewing History**

```bash
# View commits
git log

# Compact view
git log --oneline

# View specific commit
git show commit-hash

# See what changed
git diff
git diff --staged
```

## 🔙 **Undoing Changes**

```bash
# Discard uncommitted changes
git restore filename.txt

# Unstage file (keep changes)
git restore --staged filename.txt

# Undo last commit (keep changes)
git reset --soft HEAD~1

# Revert a commit (safe)
git revert commit-hash
```

## 🚨 **Emergency Fixes**

```bash
# Save work temporarily
git stash
git stash pop              # Restore

# See stashed changes
git stash list

# Switch branch (with uncommitted changes)
git stash                  # Save first
git checkout other-branch
git stash pop              # Restore after
```

## 🔀 **Merging**

```bash
# Merge branch into current
git merge branch-name

# Rebase (alternative to merge)
git rebase main

# Resolve conflict and continue
git add resolved-file.txt
git commit                # Or git rebase --continue
```

## 🌐 **Pull Request Workflow**

1. **Create branch**: `git checkout -b feature/my-feature`
2. **Make changes**: Edit files
3. **Stage**: `git add .`
4. **Commit**: `git commit -m "Description"`
5. **Push**: `git push origin feature/my-feature`
6. **Create PR**: On GitHub, click "Compare & pull request"
7. **Wait for review**: Address feedback
8. **After merge**: `git checkout main && git pull origin main`

## 📋 **Common Workflows**

### Daily Start
```bash
git checkout main
git pull origin main
git checkout -b feature/my-task
```

### Daily End
```bash
git add .
git commit -m "WIP: Progress on feature"
git push origin feature/my-task
```

### After PR Merged
```bash
git checkout main
git pull origin main
git branch -d feature/my-feature  # Delete local
```

## 🔍 **Finding Things**

```bash
# Search commits
git log --grep="search term"

# Find when file was changed
git log -- filename.txt

# See who changed what
git blame filename.txt

# Search code in commits
git log -S "search term"
```

## ⚙️ **Configuration**

```bash
# Set your name
git config --global user.name "Your Name"

# Set your email
git config --global user.email "your@email.com"

# View config
git config --list

# Set default branch name
git config --global init.defaultBranch main
```

## 🎯 **Commit Message Format**

```
Type: Brief description

Longer explanation if needed.

Examples:
- Feature: Add user authentication
- Fix: Resolve API timeout issue
- Update: Improve error handling
- Docs: Add setup instructions
```

## 💡 **Pro Tips**

```bash
# See remote branches
git branch -r

# See all branches (local + remote)
git branch -a

# Compare branches
git diff main..feature-branch

# See last commit
git show HEAD

# Interactive staging (choose what to commit)
git add -p
```

## 🚨 **Troubleshooting**

| Problem | Solution |
|---------|----------|
| Branch behind main | `git pull origin main` or `git merge main` |
| Can't switch branch | `git stash` or `git commit` |
| Accidentally committed to main | Create new branch, cherry-pick commit |
| Forgot to branch from main | `git checkout main && git pull && git checkout -b new-branch` |
| Commit to wrong branch | `git reset HEAD~1` then commit to correct branch |

---

**Print this out and keep it handy! 📌**

