#!/bin/bash
TODAY=$(date +%Y-%m-%d)
BACKUP_DIR="backup-$TODAY"

ls *.txt > /dev/null 2>&1
if [ $? -ne 0 ]; then
  echo "ERROR: koi .txt file nahi mili"
  exit 1
fi

mkdir -p "$BACKUP_DIR"

for f in *.txt; do
  cp "$f" "$BACKUP_DIR/"
  if [ $? -eq 0 ]; then
    echo "Backup ho gayi: $f"
  else
    echo "ERROR: backup fail hui: $f"
    exit 1
  fi
done

echo "Backup complete: $BACKUP_DIR"
echo "Ye nayi line hai"
exit 1
