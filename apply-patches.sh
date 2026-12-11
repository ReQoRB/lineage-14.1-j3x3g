#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TOP_DIR="${1:-$PWD}"
PATCH_INDEX="$SCRIPT_DIR/patches/patch_list.txt"

if [ ! -f "$PATCH_INDEX" ]; then
  echo "ERROR: $PATCH_INDEX not found."
  exit 1
fi

while IFS='|' read -r repo_path patch_file; do
  [ -n "$repo_path" ] || continue
  target="$TOP_DIR/$repo_path"
  pfull="$SCRIPT_DIR/patches/$patch_file"
  if [ ! -d "$target" ]; then
    echo "[SKIP] Missing directory: $repo_path"
    continue
  fi
  if git -C "$target" apply --reverse --check "$pfull" >/dev/null 2>&1; then
    echo "[OK]   Already applied: $repo_path"
  elif git -C "$target" apply --check "$pfull" >/dev/null 2>&1; then
    git -C "$target" apply "$pfull"
    echo "[DONE] Applied: $repo_path ($patch_file)"
  else
    echo "[FAIL] Conflict in $repo_path ($patch_file)"
    exit 1
  fi
done < "$PATCH_INDEX"

echo "All j3x3g LineageOS 14.1 patches applied cleanly."
