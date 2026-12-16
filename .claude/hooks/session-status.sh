#!/usr/bin/env bash
# SessionStart hook: print the branch, its upstream and the number of
# changed files. Local git only: no network.
root=${CLAUDE_PROJECT_DIR:-$(pwd)}
branch=$(git -C "$root" branch --show-current 2>/dev/null)
remote=$(git -C "$root" config "branch.$branch.remote" 2>/dev/null)
merge=$(git -C "$root" config "branch.$branch.merge" 2>/dev/null)
upstream=${remote:+$remote/${merge#refs/heads/}}
upstream=${upstream:-none}
dirty=$(git -C "$root" status --porcelain 2>/dev/null | wc -l)
echo "Branch: ${branch:-detached} (upstream: $upstream), $dirty changed file(s)."
[[ $branch == main ]] && echo "main is checked out: create a branch before any edit."
[[ $upstream == origin/main && $branch != main ]] && echo "WARNING: $branch tracks origin/main; a push from Fork would land on main."
exit 0
