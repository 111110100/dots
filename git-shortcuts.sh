#!/usr/bin/env bash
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
