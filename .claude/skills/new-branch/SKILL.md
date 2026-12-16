---
name: new-branch
description: Create a new git branch from a fresh origin/main or from a feature staging branch, tracking its own name on origin, never its base. Use when the user types /new-branch <type/subject> [base], or whenever work must start on a new branch.
argument-hint: <type/subject> [base]
---

# New branch

Create the branch from a fresh `origin/<base>`. The base is `main`
unless a staging branch `feature/<name>` is given; a staging branch
itself always starts from `main`.

## Steps

1. **Check the name.** It must be `<type>/<subject>`, with `<type>` a
   Conventional Commit type (`feat`, `fix`, `refactor`, `perf`, `test`,
   `docs`, `chore`, `ci`, `build`, `style`), or `feature/<name>` for a
   staging branch. If not, propose a corrected name and stop.
2. **Check the tree.** Run `git status --porcelain`. If anything is
   listed, stop and tell the user: the changes would follow the
   checkout. Never stash.
3. **Create it:**

   ```bash
   git fetch origin
   git checkout --no-track -b <branch> origin/<base>
   git config branch.<branch>.remote origin
   git config branch.<branch>.merge refs/heads/<branch>
   ```

4. **Verify.** `git status -sb` must show `<branch>...origin/<branch>`
   (`[gone]` is expected until the user pushes). If it shows
   `origin/<base>`, fix the config before any edit.
5. **Report** in one line: the branch and the commit it starts from.

## Never

- Track `origin/main` or a staging branch: Fork would push onto it.
- Push or stash.
