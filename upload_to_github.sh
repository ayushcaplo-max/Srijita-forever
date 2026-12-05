#!/bin/bash
# ------------------------------------------------------------
# prompt.md ko GitHub par upload karne ki script
#
# Use kaise karein:
# 1. GitHub par ek naya EMPTY repo banao (jaise: our-forever-prompt)
# 2. Neeche REPO_URL mein apna username aur repo ka naam daalo
# 3. prompt.md aur ye script ek hi folder mein rakho
# 4. Terminal mein chalao:  bash upload_to_github.sh
# ------------------------------------------------------------

REPO_URL="https://github.com/YOUR_USERNAME/our-forever-prompt.git"
BRANCH="main"
COMMIT_MSG="Add Our Forever website prompt"

# Check: prompt.md maujood hai ya nahi
if [ ! -f "prompt.md" ]; then
  echo "Error: prompt.md is folder mein nahi mila."
  exit 1
fi

# Check: REPO_URL badla gaya ya nahi
if [[ "$REPO_URL" == *"YOUR_USERNAME"* ]]; then
  echo "Error: Pehle script mein REPO_URL apne GitHub repo ka link daalo."
  exit 1
fi

# Git initialize (agar pehle se nahi hai)
if [ ! -d ".git" ]; then
  git init
fi

# File add aur commit
git add prompt.md
git commit -m "$COMMIT_MSG"

# Branch ka naam main rakho
git branch -M "$BRANCH"

# Remote set karo (pehle se hai to update kar do)
if git remote | grep -q "^origin$"; then
  git remote set-url origin "$REPO_URL"
else
  git remote add origin "$REPO_URL"
fi

# Upload (push)
git push -u origin "$BRANCH"

echo ""
echo "Done! Prompt GitHub par upload ho gaya."
