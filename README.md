# dot_files

My shell, editor and terminal configuration. Files live in this repo and are
symlinked into place, so editing a config on the machine edits it in the repo.

The full setup (`scripts/install.sh`) targets Linux. On macOS I only use the
Neovim config and the iTerm2 profile; see [macOS](#macos) before running
anything there.

## What's in here

| Path | Linked to | Contents |
| --- | --- | --- |
| `config/nvim/` | `~/.config/nvim` | Neovim config (lazy.nvim, LSP, fzf-lua, treesitter) |
| `config/ghostty/`, `kitty/`, `alacritty/`, `wezterm/` | `~/.config/<name>` | Terminal configs |
| `config/iterm2/zayan-profile.json` | iTerm2 DynamicProfiles (manual, macOS) | iTerm2 profile |
| `config/starship.toml` | `~/.config/starship.toml` | Starship prompt |
| `home/` | `~/` | `.zshrc`, `.zshenv`, `.bashrc`, `.gitconfig`, `.p10k.zsh` |
| `shell/linux_aliases.sh` | `~/.aliases` | Shell aliases |
| `shell/prompt_switcher.sh` | sourced by `.zshrc` | `toggle` between Starship and Powerlevel10k |
| `scripts/` | `~/scripts` | Install, update and check scripts |

## Requirements

- git, zsh, [Oh My Zsh](https://ohmyz.sh/)
- Neovim 0.12.5 (other versions work but print a warning on startup)
- A Nerd Font: JetBrainsMono Nerd Font is what the terminal configs expect
- An SSH key added to your GitHub account. `home/.gitconfig` rewrites every
  `https://github.com/` URL to SSH, so plugin installs fail without one.

The full list of optional tools is in [DEPENDENCIES.md](./DEPENDENCIES.md).

`home/.gitconfig` contains my name, email and GPG signing key. If you're not
me, edit it in your clone before installing (the agent instructions below
cover this).

## Install with an AI agent

[`llms.txt`](./llms.txt) has step-by-step instructions written for coding
agents (Claude Code, Cursor, Codex and similar), including backups, the macOS
differences and the `.gitconfig` changes. Paste this into your agent:

```
Read https://raw.githubusercontent.com/Zayan-Mohamed/dot_files/main/llms.txt
and install these dotfiles for me. Ask before replacing any of my files.
```

## Install (Linux)

1. Clone into `~/dot_files`. The scripts assume this exact path.

   ```bash
   git clone git@github.com:Zayan-Mohamed/dot_files.git ~/dot_files
   ```

2. Back up anything you want to keep. `install.sh` **deletes** existing files
   at each target (`~/.zshrc`, `~/.gitconfig`, `~/.config/nvim`, `~/scripts`
   and so on) before linking. It does not make backups.

3. Run the installer:

   ```bash
   ~/dot_files/scripts/install.sh
   ```

   It links everything in the table above and installs the Powerlevel10k theme
   and the Oh My Zsh plugins `zsh-autosuggestions`, `zsh-syntax-highlighting`,
   `zsh-history-substring-search` and `zsh-autopair`. It is safe to run again.

4. Start a new shell and check the result:

   ```bash
   exec zsh
   ~/scripts/health_check.sh   # broken symlinks, missing essentials
   ~/scripts/check_tools.sh    # optional CLI tools and how to install them
   ```

## macOS

Don't run `install.sh` on a Mac. `home/.zshrc` and `config/ghostty/config`
contain Linux paths (Linuxbrew, `/usr/bin/zsh`) and would replace working
macOS configs. Link the pieces you want by hand instead.

**Neovim**

```bash
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null
ln -s ~/dot_files/config/nvim ~/.config/nvim
```

**iTerm2**

```bash
brew install --cask font-jetbrains-mono-nerd-font
ln -s ~/dot_files/config/iterm2/zayan-profile.json \
  ~/Library/Application\ Support/iTerm2/DynamicProfiles/zayan-profile.json
```

Then in iTerm2: Settings (`⌘,`) > Profiles > select **Zayan (Ghostty)** >
Other Actions > Set as Default.

The profile mirrors the Ghostty config (Blue Matrix / dayfox colors that follow
the system appearance, JetBrainsMono 12, 10px padding) and adds:

- A "Zayan Faisal" badge in the top-right of each pane
- Windows open maximized
- A status bar with directory, git branch, CPU, memory and clock
- Shell integration, loaded automatically: `⌘⇧↑`/`⌘⇧↓` jump between
  commands, `⌘⇧A` selects the last command's output, `⌥⌘A` notifies you when
  the running command finishes
- A drop-down terminal on `⌃`` (the "Zayan (Drop-down)" profile)
- `⌘`-click a file path to open it in Neovim at that line
  (`scripts/iterm_open_in_nvim.sh`)
- `⌃h/j/k/l` to move between split panes

iTerm2 only rereads the profile after a restart (`⌘Q` and reopen), because it
doesn't notice edits made through the symlink. If you check out a commit that
doesn't have the profile file, iTerm2 drops it and resets your default profile;
set it as default again afterwards.

## Neovim

On first launch lazy.nvim clones all plugins. Open `:Lazy` to see progress
and `:Lazy update` to update them. Plugin versions are pinned in
`config/nvim/lazy-lock.json`; commit that file after updating.

**Python provider.** UltiSnips needs `pynvim`. The config looks for a
dedicated virtualenv first, so it doesn't depend on whichever Python is active:

```bash
uv venv ~/.local/share/nvim/python-host
uv pip install --python ~/.local/share/nvim/python-host/bin/python pynvim
```

Check it with `:checkhealth provider`.

**Language servers.** Servers are enabled only if their executable is on
`PATH`; missing ones produce a "not found" message at startup. To install all
of them:

```bash
brew install lua-language-server pyright ruff bash-language-server yaml-language-server
npm install -g vim-language-server
```

Keybindings are documented in [NVIM_KEYBINDINGS.md](./NVIM_KEYBINDINGS.md) and
a longer walkthrough is in [NVIM_STUDY_GUIDE.md](./NVIM_STUDY_GUIDE.md).

## Day-to-day use

**Changing a config.** Because configs are symlinks, edit them in place
(`~/.config/nvim/...`, `~/.zshrc`) or in `~/dot_files`; it's the same file.
Commit from `~/dot_files` when you're happy with it.

**Pulling changes on another machine.** `git pull` in `~/dot_files`. Re-run
`install.sh` only if new top-level configs were added.

**Syncing unlinked configs back.** If a config on the machine is a real file
rather than a symlink (for example, an app overwrote the link),
`~/scripts/update.sh` copies it into the repo. It backs up the repo's version
to `backups/update_<timestamp>/` first. Linked configs are skipped.

**Switching prompts.**

```bash
toggle            # switch between Starship and Powerlevel10k
toggle starship
toggle p10k
check-prompt      # show which one is active
exec zsh          # apply
```

See [config/STARSHIP_GUIDE.md](./config/STARSHIP_GUIDE.md) for Starship
configuration.

## Scripts

| Script | What it does |
| --- | --- |
| `install.sh` | Links configs, dotfiles, aliases and `~/scripts`; installs Zsh plugins and Powerlevel10k |
| `update.sh` | Copies unlinked system configs back into the repo, with backups |
| `install_zsh_plugins.sh` | Installs missing Oh My Zsh plugins (run by `install.sh`) |
| `health_check.sh` | Reports broken symlinks and missing dependencies |
| `check_tools.sh` | Lists recommended CLI tools that aren't installed |
| `fix_nested.sh` | Fixes accidental `config/<name>/<name>` nesting from bad copies |
| `iterm_open_in_nvim.sh` | Used by iTerm2 for `⌘`-click to Neovim |

## Troubleshooting

**`git@github.com: Permission denied (publickey)` during plugin installs.**
Your SSH key isn't loaded. On macOS, run
`ssh-add --apple-use-keychain ~/.ssh/id_ed25519` once and add
`UseKeychain yes` and `AddKeysToAgent yes` under `Host *` in `~/.ssh/config`
so it survives restarts.

**`Failed to load python3 host` in Neovim.** `pynvim` isn't installed for the
Python Neovim is using. Create the virtualenv described under
[Neovim](#neovim).

**`Expect nvim version X, but your current nvim version is Y`.** The check in
`config/nvim/init.lua` wants an exact match. Update `expected_version` there
after upgrading Neovim.

## Other docs

- [QUICKSTART.md](./QUICKSTART.md): shorter setup notes
- [DEPENDENCIES.md](./DEPENDENCIES.md): required and optional tools
- [MODERN_CLI_TOOLS.md](./MODERN_CLI_TOOLS.md): bat, fd, delta, yazi and others

## License

MIT. See [LICENSE](./LICENSE).
