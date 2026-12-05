#!/bin/bash

echo "=== Git Sync === CC Studio ==="

STASHED=false

# Check for uncommitted local changes
if [ -n "$(git status --porcelain)" ]; then
    echo "Warning: You have uncommitted local changes."
    read -p "Do you want to stash changes before pulling? (y/n): " STASH_CHOICE
    
    if [ "$STASH_CHOICE" = "y" ]; then
        git stash
        echo "Local changes stashed."
        STASHED=true
    fi
fi

# Fetch and pull remote changes
echo "Pulling remote updates..."
git pull origin main

# Restore stashed changes if applicable
if [ "$STASHED" = true ]; then
    echo "Restoring stashed changes..."
    git stash pop
fi

echo "Repository up to date."
