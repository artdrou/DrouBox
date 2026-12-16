---
name: pre-pr
description: Run every check a DrouBox branch needs before its pull request - size and scope, the host tests, the firmware build when libDaisy is available, the review agents for the touched paths - then draft the PR body. Use when the user types /pre-pr, says "pr" before a PR is drafted, or work on a branch is finished.
---

# Pre-PR

Run on the branch, against its base: the feature's staging branch
`feature/<name>` it started from, or `main` for a staging branch's
final PR and for work outside any feature. Stop at the first hard
failure, fix it, and run that step again.

## 1. Scope and size

```bash
git fetch origin -q
git diff --stat origin/<base>...HEAD
git diff --stat
git log --format=%s origin/<base>..HEAD
```

Warn, and propose a split, when there are more than 25 files (tests not
counted), more than 500 changed lines (pure moves aside), or more than
one commit scope. List uncommitted changes; they are not in the PR.

If the branch changes the drouAudioLib pin, check the tag exists on
GitHub: `git -C ../drouAudioLib ls-remote --tags origin <tag>`.

## 2. Format

Only if the repo has a `.clang-format`: `clang-format --dry-run -Werror`
on every changed `*.cpp`, `*.h`. Never reformat moved code in a move
commit.

## 3. Build and test

From clean build directories, per `.claude/rules/testing.md`:

1. Host tests (MSYS2 GCC), all of them. Report the count from the run.
2. Firmware build, when `lib/`, `firmware/` or a `CMakeLists.txt`
   changed and libDaisy and DaisySP are checked out. If they are not,
   say so in the PR's Testing; do not claim the firmware builds.

## Final PR of a feature

When the branch is `feature/<name>` and the base is `main`, also run CI
by hand and wait for it to pass before drafting:

```bash
gh workflow run Tests --ref feature/<name>
gh run watch $(gh run list --workflow Tests --branch feature/<name> --limit 1 --json databaseId -q '.[0].databaseId') --exit-status
```

## 4. Review agents

Launch, in parallel, `correctness-reviewer` and the agents whose paths
the diff touches:

| Agent | When the diff touches |
|---|---|
| `correctness-reviewer` | always |
| `doc-rules-reviewer` | any C++ file |
| `rt-safety-reviewer` | `lib/*/effects/`, `lib/*/core/`, `lib/*/dsp/`, `firmware/` |
| `layering-reviewer` | any `#include` change or any `CMakeLists.txt` |

Give each the branch name and the list of changed files. Fix confirmed
findings in this branch's scope, one commit each; list the rest for the
user.

## 5. Draft

- **PR body**: `## What`, `## Why`, `## Testing`, per the writing-style
  rule. Testing lists what actually ran, with the test count from the
  run. No Claude attribution line.
- Write the body to the scratchpad and give its full path.

## Never

- Push or open the PR here. The PR is opened after the user approves
  the text and pushes. It targets the base found above.
