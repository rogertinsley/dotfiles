# dotfiles

![macOS](https://img.shields.io/badge/macOS-000000?style=flat&logo=apple&logoColor=white)
![Neovim](https://img.shields.io/badge/Neovim-57A143?style=flat&logo=neovim&logoColor=white)
![Zsh](https://img.shields.io/badge/Zsh-F15A24?style=flat&logo=zsh&logoColor=white)
![Tmux](https://img.shields.io/badge/Tmux-1BB91F?style=flat&logo=tmux&logoColor=white)
![Starship](https://img.shields.io/badge/Starship-DD0B78?style=flat&logo=starship&logoColor=white)
![Homebrew](https://img.shields.io/badge/Homebrew-FBB040?style=flat&logo=homebrew&logoColor=black)
![GNU Stow](https://img.shields.io/badge/GNU%20Stow-managed-blue?style=flat)

Personal dotfiles for macOS, managed with [GNU Stow](https://www.gnu.org/software/stow/). Configs are symlinked into `~/.config` via `.stowrc`.

## Install

Clone the repo and run the setup script — it handles everything:

```bash
git clone https://github.com/rogertinsley/dotfiles.git ~/dotfiles
cd ~/dotfiles
./setup.sh
```

This will:
1. Install Homebrew (if not already installed)
2. Install all packages from `Brewfile`
3. Symlink configs into `~/.config`, `~/.zshrc` into `$HOME`, and scripts into `~/.local/bin` via `stow`
4. Install tmux plugins via TPM
5. Install the pinned Rexessions session picker for Rex

After that, open a new shell and you're done. Neovim plugins install automatically on first launch.

## What's included

| Tool | Config |
|---|---|
| [Zsh](https://zsh.sourceforge.io) | `zsh/` (modular — see below) |
| [Git](https://git-scm.com) (with [delta](https://github.com/dandavison/delta)) | `git/` |
| [Neovim](https://neovim.io) (LazyVim) | `nvim/` |
| [Tmux](https://github.com/tmux/tmux) | `tmux/` |
| [Rex](https://www.superlogical.com/rex) | `rex/` |
| [Zellij](https://zellij.dev) | `zellij/` |
| [Starship](https://starship.rs) | `starship/` |
| [Ghostty](https://ghostty.org) | `ghostty/` |
| [Alacritty](https://alacritty.org) | `alacritty/` |
| [btop](https://github.com/aristocratos/btop) | `btop/` |
| [k9s](https://k9scli.io) | `k9s/` |
| [Television](https://github.com/alexpasmantier/television) | `television/` |
| [Lazygit](https://github.com/jesseduffield/lazygit) | `lazygit/` |
| [Yazi](https://yazi-rs.github.io) | `yazi/` |

Linux-only configs (Hyprland, etc.) live under `linux/` and are ignored by Stow on macOS.

## Rex

To install just the Rex package from the dotfiles directory, run `bash rex/install-rexessions.sh` and `stow --restow rex`. Open **Reload Config** from Rex's command palette to activate the shortcuts. They use the same Ctrl+S prefix as tmux.

| Shortcut | Action |
|---|---|
| Ctrl+S, then f | Find and switch sessions with Rexessions |
| Ctrl+S, then h or v | Split right or down |
| Ctrl+S, then r | Reload configuration |
| Ctrl+S, then [ | Enter copy mode |
| Ctrl+S twice | Send Ctrl+S to the focused terminal |
| Option+1 through Option+9 | Jump to a numbered tab |

Rexessions needs `fzf` and `jq` from the Brewfile. Enable **Remote Control** in Rex Settings if you want it to switch sessions after you make a selection.

In **Settings → Interface → Toolbar**, select **Above**. In **Settings → Themes**, import `~/.config/rex/themes/catppuccin-mocha.conf` as the dark palette.

## Zsh structure

`.zshrc` is a slim loader that sources modular config files:

```
~/.zsh/
├── configs/           # sourced alphabetically
│   ├── aliases.zsh
│   ├── completion.zsh
│   ├── environment.zsh
│   ├── history.zsh
│   ├── options.zsh
│   ├── tools.zsh
│   └── post/          # sourced after configs/
│       └── plugins.zsh
└── functions/         # autoloaded via fpath
    ├── g              # git status / git passthrough
    ├── gwt            # git worktree helper
    ├── mkd            # mkdir + cd
    ├── ta             # tmux attach
    └── tn             # tmux new session
```

To add config, drop a `.zsh` file in `configs/`. To add a function, drop a file in `functions/`. No `.zshrc.local` edits needed.

## Scripts

Custom scripts live in `bin/` and stow into `~/.local/bin` (already on `PATH`):

| Script | Usage |
|---|---|
| `whats-in-port` | Show processes on a given port |
| `killport` | Kill process on a given port |
| `git-cleanup` | Delete local branches gone from remote |
| `docker-nuke` | Prune containers, images, volumes, networks |
| `weather` | Quick terminal weather via wttr.in |
| `localip` | Show local and public IP |
| `extract` | Universal archive extractor |

To add a script, drop it in `bin/.local/bin/`, make it executable, and re-stow.

## Local overrides

Machine-specific config (work credentials, tool paths, etc.) goes in `~/.zshrc.local`, which is sourced at the end of `.zshrc` but not tracked by this repo. For example:

```bash
# ~/.zshrc.local
export USE_GKE_GCLOUD_AUTH_PLUGIN=true
export PATH="$PATH:$HOME/.lmstudio/bin"
```

## Homebrew

```bash
# Back up current packages
brew bundle dump --force

# Install from Brewfile on a fresh machine
brew bundle
```
