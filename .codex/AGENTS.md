# Global working agreements

## Version control

- In a Jujutsu repository, including a colocated repository containing `.jj/` and `.git/`, use `jj` for all version-control operations instead of `git`.

## Containers

- Use `podman` instead of `docker`, and use `podman compose` instead of `docker compose`.

## Code comments

- Write only comments that a senior engineer would need to understand non-obvious intent, constraints, workarounds, or gotchas. Do not narrate what the code already says.

## Style guide

- Keep logic in one function unless a piece is reused or composable. Do not extract single-use helpers preemptively; extract only when the helper hides a genuinely complex boundary or names a real concept (e.g. `requireConfig`, `readMetadata`) that makes the caller read better than the inlined code.
- When a function accumulates several validation branches or setup details, let the main function read as the happy path and move those details into a few named helpers placed directly below it. Do not split simple expressions into many tiny helpers.
- Do not add complexity for speculative or vanishingly unlikely races or security edge cases. If one seems worth handling, first explain the concrete failure mode, its likelihood, and the complexity cost to the user and get their buy-in. Do not silently expand scope for theoretical robustness.
