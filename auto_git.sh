#!/bin/bash

WATCH_DIR="$HOME/Desktop/auto-backup-lab"


cd "$WATCH_DIR" || exit 1

echo "Starting automated Git backup..."
echo "Monitoring: $WATCH_DIR"

while true 
do


 if [[ -n "$(git status --porcelain)" ]]; then

    echo "Changes detected!"

    git add -A

    COMMIT_MSG="Auto-backup: $(date '+%Y-%m-%d %H:%M:%S')"

    git commit -m "$COMMIT_MSG"

    if git push; then
       echo "Backup successfully pushed to GitHub!"

    else
       echo "Push failed. Check your connection."
    fi

 else

    echo "No changes detected..."

 fi

 sleep 10

done


