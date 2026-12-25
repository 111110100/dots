# Git Aliases Reference & Usage Guide

A complete guide to using your custom Git aliases for daily workflows, undoing commits/pushes, stashing work-in-progress, and managing GitHub Pull Requests.

---

## Quick Setup

If you haven't installed these aliases yet, paste the following block into your terminal:

```bash
# --- Undo Commits & Pushes ---
git config --global alias.uncommit 'reset --soft HEAD~1'
git config --global alias.unpush '!git revert HEAD --no-edit && git push origin $(git branch --show-current)'

# --- Status & History ---
git config --global alias.st 'status -sb'
git config --global alias.lg 'log --graph --pretty=format:"%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset" --abbrev-commit'
git config --global alias.last 'log -1 HEAD --stat'

# --- Staging & Quick Fixes ---
git config --global alias.amend 'commit --amend --no-edit'
git config --global alias.unstage 'reset HEAD --'
git config --global alias.discard 'checkout --'

# --- Sync & Branches ---
git config --global alias.sync '!git pull --rebase --prune'
git config --global alias.branches 'branch --sort=-committerdate'

# --- Stashing Work-In-Progress ---
git config --global alias.save 'stash push -u -m'
git config --global alias.pop 'stash pop'
git config --global alias.stashes 'stash list'

# --- GitHub Pull Requests ---
git config --global alias.pr '!git push -u origin $(git branch --show-current)'
git config --global alias.pr-fetch '!f() { git fetch origin pull/$1/head:pr-$1 && git checkout pr-$1; }; f'
git config --global alias.pr-clean '!git branch | grep "pr-" | xargs -r git branch -D'

# --- List aliases ---
git config --global alias.aliases '!git config --get-regexp "^alias\." | sed -e "s/^alias\.//" -e "s/ /\t= /" | column -t -s $'\''\t'\'''
```

---

## 1. Undoing Commits & Pushes

### `git uncommit`
* **Underlying Command:** `git reset --soft HEAD~1`
* **What it does:** Removes your most recent local commit from branch history while keeping all modified files safely in the staging area. Use this **only** for commits that have not been pushed to GitHub yet.
* **Example:**
  ```bash
  # You committed too early and forgot to include a change
  git uncommit

  # Edit or add more files, then recommit
  git add config.php
  git commit -m "Update database configuration"
  ```

### `git unpush`
* **Underlying Command:** `!git revert HEAD --no-edit && git push origin $(git branch --show-current)`
* **What it does:** Creates a new commit that cleanly reverses the changes of your last pushed commit and pushes that revert to your current branch on GitHub. It preserves shared history and works safely on protected branches.
* **Example:**
  ```bash
  # You pushed a commit to main (or a feature branch) that broke the build
  git unpush
  ```

---

## 2. Status & History

### `git st`
* **Underlying Command:** `git status -sb`
* **What it does:** Displays a compact, short-format summary of your current branch, ahead/behind commit counts, and modified or untracked files.
* **Example:**
  ```bash
  git st
  # Output:
  # ## main...origin/main [ahead 1]
  #  M index.php
  # ?? notes.txt
  ```

### `git lg`
* **Underlying Command:** `git log --graph --pretty=format:"%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset" --abbrev-commit`
* **What it does:** Displays a color-coded, one-line-per-commit visual graph showing branch merges, tags, abbreviated commit hashes, relative timestamps, and authors.
* **Example:**
  ```bash
  # View full visual log
  git lg

  # View only the last 10 commits
  git lg -n 10
  ```

### `git last`
* **Underlying Command:** `git log -1 HEAD --stat`
* **What it does:** Shows the full commit message, author, date, and list of changed files (with line additions/deletions) for your most recent commit.
* **Example:**
  ```bash
  git last
  ```

---

## 3. Staging & Quick Fixes

### `git amend`
* **Underlying Command:** `git commit --amend --no-edit`
* **What it does:** Folds any newly staged changes into your previous commit without changing its commit message. *(Only use on unpushed commits.)*
* **Example:**
  ```bash
  # You just committed, then realized you missed a typo in README.md
  git add README.md
  git amend
  ```

### `git unstage`
* **Underlying Command:** `git reset HEAD --`
* **What it does:** Removes files from the staging area back to your working directory without discarding your file edits.
* **Example:**
  ```bash
  # Unstage a specific file you aren't ready to commit
  git unstage .env.example

  # Unstage all staged files
  git unstage
  ```

### `git discard`
* **Underlying Command:** `git checkout --`
* **What it does:** Reverts unstaged modifications in tracked files back to their last committed state. **Warning:** This permanently deletes uncommitted edits to those files.
* **Example:**
  ```bash
  # Discard experimental changes in a single file
  git discard app/utils.js
  ```

---

## 4. Sync & Branch Management

### `git sync`
* **Underlying Command:** `!git pull --rebase --prune`
* **What it does:** Fetches the latest changes from remote, removes stale remote-tracking branches (`--prune`), and replays your unpushed local commits cleanly on top of the updated remote branch (`--rebase`).
* **Example:**
  ```bash
  # Update your current branch cleanly without creating a merge commit
  git sync
  ```

### `git branches`
* **Underlying Command:** `git branch --sort=-committerdate`
* **What it does:** Lists all local branches sorted by most recent commit activity, keeping active work at the top.
* **Example:**
  ```bash
  git branches
  ```

---

## 5. Stashing Work-In-Progress

### `git save`
* **Underlying Command:** `git stash push -u -m`
* **What it does:** Saves both modified tracked files **and new untracked files** (`-u`) into a named stash so you can switch branches with a clean working directory.
* **Example:**
  ```bash
  git save "WIP: user authentication middleware"
  ```

### `git stashes`
* **Underlying Command:** `git stash list`
* **What it does:** Lists all saved stashes along with their stash index (e.g., `stash@{0}`) and descriptive messages.
* **Example:**
  ```bash
  git stashes
  # Output:
  # stash@{0}: On feature/auth: WIP: user authentication middleware
  ```

### `git pop`
* **Underlying Command:** `git stash pop`
* **What it does:** Re-applies your most recently saved stash (`stash@{0}`) back into your working directory and removes it from the stash list.
* **Example:**
  ```bash
  # Restore your latest saved work-in-progress
  git pop

  # Or restore a specific older stash by index
  git pop stash@{1}
  ```

---

## 6. GitHub Pull Requests

### `git pr`
* **Underlying Command:** `!git push -u origin $(git branch --show-current)`
* **What it does:** Pushes your current local branch to GitHub, sets up remote upstream tracking (`-u`), and displays the direct link in your terminal to open a Pull Request.
* **Example:**
  ```bash
  git checkout -b fix/login-redirect
  git commit -am "Fix post-login redirect URL"
  git pr
  ```

### `git pr-fetch`
* **Underlying Command:** `!f() { git fetch origin pull/$1/head:pr-$1 && git checkout pr-$1; }; f`
* **What it does:** Fetches a GitHub Pull Request by its PR number into a local branch named `pr-<number>` and switches to it immediately for local testing or code review.
* **Example:**
  ```bash
  # Fetch and check out Pull Request #42
  git pr-fetch 42
  ```

### `git pr-clean`
* **Underlying Command:** `!git branch | grep "pr-" | xargs -r git branch -D`
* **What it does:** Deletes all temporary local `pr-*` branches created by `git pr-fetch` once you finish reviewing them.
* **Example:**
  ```bash
  # Switch back to main first, then clean up reviewed PR branches
  git checkout main
  git pr-clean
  ```
