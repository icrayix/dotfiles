## Version control
- In a jj repo (including jj colocated repos with `.git/`), use `jj` for all version-control operations instead of `git`.

## Containers
- Always use `podman` instead of `docker` (and `podman compose` instead of `docker compose`).

## Code comments
- Only write comments a senior engineer would need to understand the code: non-obvious intent, constraints, workarounds, and gotchas. Don't narrate what the code already says.

## Style guide
- Keep logic in one function unless a piece is reused or composable. Don't extract single-use helpers preemptively; extract only when the helper hides a genuinely complex boundary or names a real concept (e.g. `requireConfig`, `readMetadata`) that makes the caller read better than the inlined code.
- When a function accumulates several validation branches or setup details, let the main function read as the happy path and move those details into a few named helpers placed directly below it. Don't split simple expressions into many tiny helpers.
- Don't add complexity for speculative or vanishingly unlikely races or security edge cases. If one seems worth handling, first explain the concrete failure mode, its likelihood, and the complexity cost, and get my buy-in. Don't silently expand scope for theoretical robustness.
