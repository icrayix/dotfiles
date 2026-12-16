# Dotfiles

- The repo root mirrors `$HOME`. It is deployed with GNU stow from the repo root: `stow .` (target is the parent dir, `~`).
- Run `stow -n -v .` (dry run) before stowing. A real file already in `~` makes stow refuse; `stow --adopt .` moves it into the repo, overwriting the repo copy, so review the diff afterwards.
- Files that belong to the repo only (like this one) must be listed in `.stow-local-ignore`, or stow links them into `~`.
- `~/.local/bin` is the only user bin dir on PATH. Make tools install there through their own config (cargo `install.root`, `GOBIN`, bun `globalBinDir`, ...) or symlink their binary into it; never add a tool's bin dir to PATH.
- The repo is public on GitHub. Never add secrets, tokens, or anything work-related.
- Don't push unless asked.
