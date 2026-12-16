#!/usr/bin/env bash
# PreToolUse hook: block Claude's file edits in this repo while main is
# checked out. Finds the repo from the edited file's path. No jq needed.
input=$(cat)
file=$(printf '%s' "$input" | tr -d '\n' \
  | sed -n 's/.*"\(file_path\|notebook_path\)"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\2/p' \
  | sed 's/\\\\/\//g')
[[ -z $file ]] && exit 0
dir=$(dirname "$file")
while [[ ! -d $dir ]]; do parent=$(dirname "$dir"); [[ $parent == "$dir" ]] && exit 0; dir=$parent; done
branch=$(git -C "$dir" branch --show-current 2>/dev/null) || exit 0
if [[ $branch == main ]]; then
  echo "main is checked out: create a branch first (/new-branch), never edit on main." >&2
  exit 2
fi
exit 0
