# less

A lightweight `zimfw` module that enables `--mouse` and `--wheel-lines=3` in `LESS` when the installed `less` binary supports it, while preserving `zimfw/utility`'s default `LESS` flags on older systems.

## Behavior

- Runs `less --mouse --version` once and caches the result in `${XDG_CACHE_HOME:-${HOME}/.cache}/zimfw/less-mouse.zsh`.
- On subsequent shell startups, sources the cache directly with zero subprocess forks.
- Automatically re-checks if the `less` binary is updated (via `-nt` timestamp comparison).
- Must be loaded **after** `zmodule utility` in `.zimrc`.
