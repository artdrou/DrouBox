---
name: new-branch
description: Create a new git branch from a fresh origin/main that tracks its own name on origin, never origin/main. Use when the user types /new-branch <type/subject>, or whenever work must start on a new branch.
argument-hint: <type/subject>
---

# New branch

Create `$ARGUMENTS` from a fresh `origin/main`.

## Steps

1. **Check the name.** It must be `<type>/<subject>`, with `<type>` a
   Conventional Commit type (`feat`, `fix`, `refactor`, `perf`, `test`,
   `docs`, `chore`, `ci`, `build`, `style`). If not, propose a
   corrected name and stop.
2. **Check the tree.** Run `git status --porcelain`. If anything is
   listed, stop and tell the user: the changes would follow the
   checkout. Never stash.
3. **Create it:**

   ```bash
   git fetch origin
   git checkout --no-track -b <branch> origin/main
   git config branch.<branch>.remote origin
   git config branch.<branch>.merge refs/heads/<branch>
   ```

4. **Verify.** `git status -sb` must show `<branch>...origin/<branch>`
   (`[gone]` is expected until the user pushes). If it shows
   `origin/main`, fix the config before any edit.
5. **Report** in one line: the branch and the commit it starts from.

## Never

- Track `origin/main`: Fork would push the branch onto `main`.
- Push or stash.
