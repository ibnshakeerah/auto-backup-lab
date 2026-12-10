#!/bin/bash

LOG_FILE="$HOME/Desktop/backup.log"

WATCH_DIR="$HOME/Desktop/auto-backup-lab"


cd "$WATCH_DIR" || exit 1

echo "Starting automated Git backup..."
echo "Monitoring: $WATCH_DIR"

while true 
do


 if [[ -n "$(git status --porcelain)" ]]; then

    echo "Changes detected!"

    CHANGED_FILES=$(git status --short)

    git add -A

    COMMIT_MSG="Auto-backup: $(date '+%Y-%m-%d %H:%M:%S')"

    git commit -m "$COMMIT_MSG"

    
    if git push; then

       echo "Backup successfully pushed to GitHub!"

       {
          echo "--------------------------------"
          echo "Backup Date: $(date '+%Y-%m-%d %H:%M:%S')"
          echo "Changed Files:"
          echo "$CHANGED_FILES"
          echo "Status: SUCCESS"
          echo
        } >> "$LOG_FILE"

    else

        echo "Push failed. Check your connection."

       {
          echo "Backup Date: $(date '+%Y-%m-%d %H:%M:%S')"
          echo "Changed Files:"
          echo "$CHANGED_FILES"
          echo "Status: FAILED"
          echo
        } >> "$LOG_FILE"

    fi

    

 else

    echo "No changes detected..."

 fi

 sleep 10

done


