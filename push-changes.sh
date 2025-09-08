#!/bin/bash

# Script to commit and push changes to GitHub

echo "Committing and pushing changes to GitHub..."

# Add all changes
git add .

# Prompt for commit message
echo "Enter commit message:"
read commit_message

# Commit changes
git commit -m "$commit_message"

# Push to GitHub
git push origin main

echo "Changes pushed to GitHub successfully!"
