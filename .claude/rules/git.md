# Git

Claude commits locally. The user pushes, merges and publishes.

## Allowed

- Read anything: `status`, `log`, `diff`, `show`, `fetch`.
- Create and check out working branches (see below).
- Stage and commit on a working branch, one step per commit.
- Read-only `gh`: `pr list/view/diff/checks`, `run view`, `issue view`.
- `gh pr create`, once the user has approved the PR's text and pushed.

## Only when the user asks for that action

- `push`, and never `push --force` unless told to for that branch.
- `merge` into `main`, `gh pr merge`.
- Create or push a tag; delete a branch or tag, locally or on GitHub.
- Rewrite history (amend, reset, rebase) once a commit is on GitHub.

## Never

- Any change on `main`, even unstaged. If `main` is checked out when
  work is asked for, create a branch first.
- `git stash`, or `git checkout <rev> -- <file>` over uncommitted work.
  To compare states, use `git show <rev>:<path>` into the scratchpad.

## Creating a branch

A branch must never track `origin/main` or its staging branch: Fork
would push to it. The `/new-branch` skill creates one correctly.

## Staging branches

- Each feature gets a staging branch `feature/<name>`, e.g.
  `feature/integration`. It is created from `origin/main` like any
  branch.
- The feature's move, fix, test, perf and feat branches start from
  `origin/feature/<name>`, and their PRs target it.
- When the feature is done, one PR merges `feature/<name>` into
  `main`. Before opening it, run CI by hand and wait for it to pass:
  `gh workflow run Tests --ref feature/<name>`.
- Work outside any feature (CI, Claude config, repo chores) starts
  from `origin/main` and targets `main`.

## Branch names

`<type>/<subject>`, e.g. `feat/use-drouaudiolib`, `fix/delay-lfo-rate`.
`<type>` is a Conventional Commit type: `feat`, `fix`, `refactor`,
`perf`, `test`, `docs`, `chore`, `ci`, `build`, `style`.
Staging branches are the one exception: `feature/<name>`.

## Commit messages

- `type(scope): subject`, imperative, lower case, no final period.
  The scope is mandatory.
- Scopes: `effects`, `controls`, `core`, `firmware`, `cmake`,
  `actions`, `docs`, `git`, `claude`, `cleanup`. A new scope is fine
  when none fits; one word.
- Body: why, not what. Wrapped at 72. A commit that moves code to
  drouAudioLib, or switches to a drouAudioLib tag, names it
  (`drouAudioLib@v0.1.0`).
- A behaviour fix never goes in a `refactor` commit: a move changes
  nothing else, so its diff shows a pure move.
