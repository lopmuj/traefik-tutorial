#!/usr/bin/env bash
set -eou pipefail

# Declare associative array: path => owner
# Note: Renamed from 'folders_owners' to 'paths_owners' since it may contain files
declare -A paths_owners=(
  ["traefik/"]="1000:1000"
  ["log/"]="1000:1000"
  ["step/"]="1000:1000"
)

echo "Starting permission checks..."
echo "---"

for path in "${!paths_owners[@]}"; do
  owner="${paths_owners[$path]}"

  # 1. Check if Symlink (Must be checked first)
  if [ -L "$path" ]; then
    echo -e "[SKIP] '$path' is a symlink. No action taken."

  # 2. Check if path exists (File or Directory)
  elif [ -e "$path" ]; then

    if [ -d "$path" ]; then
      # It is a Directory: Change owner recursively
      sudo chown -R "$owner" "$path"
      echo -e "[\033[1;33mUPDATE\033[0m] '$path' is a directory. Ownership changed recursively to $owner."

    elif [ -f "$path" ]; then
      # It is a File: Change owner (non-recursive)
      sudo chown "$owner" "$path"
      echo -e "[\033[1;33mUPDATE\033[0m] '$path' is a file. Ownership changed to $owner."

    else
      echo -e "[SKIP] '$path' exists but is not a standard file or directory (e.g. socket). No action taken."
    fi

  # 3. Path does not exist
  else
    # Create the FOLDER (as requested) and change owner
    sudo mkdir -p "$path"
    sudo chown "$owner" "$path"
    echo -e "[\033[1;32mCREATE\033[0m] '$path' did not exist. Directory created and ownership set to $owner."
  fi
done

echo "---"
echo "Done."
