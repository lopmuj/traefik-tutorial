#!/usr/bin/env bash
set -eou pipefail

# Configuration
# Tip: Hardcode this (e.g., "1000:1000") to ensure consistency
# regardless of who runs the script.
TARGET_OWNER="${USER}:${USER}"

items=(
  "traefik/"
)

echo "--- Checking Permissions ---"

for item in "${items[@]}"; do
  # 1. Check if Symlink (Must be first)
  if [ -L "$item" ]; then
    echo -e "[SKIP] '$item' is a symlink. Ignoring."

  # 2. Check if path exists
  elif [ -e "$item" ]; then

    if [ -d "$item" ]; then
      # CASE: Existing Folder -> Recursive change
      sudo chown -R "$TARGET_OWNER" "$item"
      echo -e "[DIR] '$item' ownership changed recursively to $TARGET_OWNER."

    elif [ -f "$item" ]; then
      # CASE: Existing File -> Flat change
      sudo chown "$TARGET_OWNER" "$item"
      echo -e "[FILE] '$item' ownership changed to $TARGET_OWNER."
    fi

  # 3. Path does not exist
  else
    # CASE: Missing -> Create Folder
    echo -e "[SKIP] '$item' does not exist. No action taken."
  fi
done

echo "---"
echo "Done."
