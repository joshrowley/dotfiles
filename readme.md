# Dotfiles

My dotfiles for configuring a system the way I like it.

## Prerequisites

- `ruby` installed with `rake`

## Installation

1. `git clone <this repo>`
2. `cd dotfiles`
3. `rake`

## Shell

The shell is zsh, macOS's default. `rake` links `zshrc`, `zlogin` and the
`zsh/` folder (as `~/.zsh`):

| File | Does |
| --- | --- |
| `zshrc` | Interactive shells: history, completion, keys, then the files below |
| `zlogin` | Gives login shells that aren't interactive the environment too, which is how GUI apps read `PATH` |
| `zsh/environment` | `PATH`, editor, rbenv, nvm, Postgres, pnpm, gcloud, the Rex CLI |
| `zsh/aliases` | Aliases |
| `zsh/prompt` | The prompt |
| `zsh/functions` | `wt`, `git-open-branch`, `git-open-pr` |
| `zsh/rex` | Rex integration |

To switch a Mac that logs in with bash: run `rake`, try it with `zsh -l` in a
tab, then `chsh -s /bin/zsh` and open a new window. The bash files
(`bash_profile`, `bashrc`, `bash/`) do the same job and stay until every
machine has switched.

Optional, loaded when Homebrew has them:
`brew install zsh-autosuggestions zsh-syntax-highlighting`.

## Installing VIM

1. `brew install vim`
1. `git clone https://github.com/VundleVim/Vundle.vim.git ~/.vim/bundle/Vundle.vim`
1. `vim .`
1. `:PluginInstall`
## Claude Code

`claude/` holds Claude Code's user settings and hook scripts. `rake` links each
file into `~/.claude/` individually, because Claude Code keeps its own runtime
files in that folder.

## Local, untracked files

Personal and machine-specific settings stay out of this repo:

- `~/.gitconfig.local`: your `[user]` name, email and signing key. `gitconfig` includes it.
- `~/.zsh/local` (`zsh/local`, gitignored): work or project aliases and env vars. `zshrc` sources it if present, and `~/.bash/local` when it isn't, so a machine that had the bash one keeps its aliases.
- `~/.bash/local` (`bash/local`, gitignored): the same for bash. `bash_profile` sources it if present.

## Prompt and shell helpers

`zsh/prompt` draws the prompt (one `git status` per prompt; `bash/prompt` is the same for bash):

```
✗1 12s 🔥  jrow»admin-costs/app/views ● :3001 (admin-costs* ↑2 rebase)
```

| Part | Means |
| --- | --- |
| `✗1` | The last command failed with that status |
| `12s` | The last command took 5 seconds or more (`PROMPT_SLOW_SECONDS`) |
| `jrow»admin-costs/app/views` | Repo, then `»` and the worktree's folder in a linked worktree (left out when it repeats the branch), then the path below the root |
| `● :3001` | A Rails server started from this checkout is running, and its port |
| `(branch* ↑2 ↓1 rebase)` | `*` untracked files, commits ahead and behind, `@sha` when detached, an operation in progress. Green clean, yellow staged, red unstaged, purple conflicts |

`zsh/functions` adds `wt`. The git aliases complete like the commands they stand for (`gco <tab>` lists branches):

- `wt`: list this repo's worktrees with branch, uncommitted changes and running server
- `wt NAME`: `cd` to the worktree whose branch or folder is NAME, or the only one containing it (tab completes)
- `wt -`: `cd` to the main checkout

## Rex

`config/rex/init.lua` links to `~/.config/rex/init.lua`. After editing it, run
`rex config check`, then `rex config reload`.

| Key | Does |
| --- | --- |
| `cmd+d` / `shift+cmd+d` | Split right / down |
| `alt+cmd+arrow` | Focus the pane in that direction (add `shift` to move the pane) |
| `shift+cmd+enter` | Zoom the pane |
| `ctrl+cmd+=` | Even out pane sizes |
| `ctrl+cmd+r` | Resize mode: arrows (`shift` for big steps), `enter` or `escape` to leave |
| `shift+cmd+n` | **Dev Layout Here**: new tab in this pane's folder with a main shell, `bin/dev` (if the project has one) and a spare shell |
| `cmd+p` | **Open Project…**: pick a git repo under `~/code` and open it in the dev layout |
| `shift+cmd+c` | **Claude Code Beside Me**: split right and start `claude` in this folder |

`zsh/rex` is the shell side (`bash/rex` for bash). The `rex` CLI is on `PATH`
in every terminal; it loads its completion, reports the working directory
(OSC 7) and marks each prompt and command (OSC 133), and adds `rex_status STATE MSG` and `rexdone`
(`bin/ci; rexdone`) for marking a pane done or failed in Rex's sidebar.

On a new Mac, after `rake`, run once:

```sh
rex skill setup     # Rex skill + session hook for Claude Code and Codex
rex terminfo setup  # xterm-rex terminfo, and an ssh guard for hosts without it
```
