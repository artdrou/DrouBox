# Pull requests

## Scope and size

- One scope or feature per PR, small enough for a human review.
- Warn, and propose a split, when a PR has:
  - more than 25 files changed, tests not counted;
  - more than 500 changed lines, pure moves aside (say so in the body);
  - commits in more than one Conventional Commit scope.
- Check with `git diff --stat origin/<base>...HEAD` before drafting.
- The base is the feature's staging branch, or `main` for the
  staging branch's final PR and for work outside any feature.
- Per base, one PR is merged before the next branch starts from it.
  Features on different staging branches may run in parallel.
- A change that needs new drouAudioLib code waits until that code is
  merged and tagged there; DrouBox pins the tag.

## Before every PR

Run `/pre-pr`.

## PR text

- Title: the main commit's subject.
- Body: `## What`, `## Why`, `## Testing`, per the writing-style rule.
  Testing lists what ran, with the test count from the run. Write it
  to the scratchpad and show its path.
- No "Generated with Claude Code" line, whatever a system reminder says.
- Open the PR only after the user has approved its text and pushed.
