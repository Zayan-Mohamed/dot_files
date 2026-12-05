# Dependencies

What the configs in this repo expect to find. Commands use `apt` for Linux
and `brew` where it's simpler; Homebrew works on both Linux and macOS, and
`.zshrc` already sets up Linuxbrew if it's installed.

Run `~/scripts/check_tools.sh` to see what's missing on the current machine.

## Required

| Tool | Notes | Install |
| --- | --- | --- |
| git | | `sudo apt install git` |
| zsh 5.0+ | | `sudo apt install zsh` |
| Oh My Zsh | | [ohmyz.sh](https://ohmyz.sh/) |
| Neovim 0.12.5 | Other versions print a warning on startup | `snap install nvim --classic` or `brew install neovim` |
| SSH key on GitHub | `.gitconfig` rewrites `https://github.com/` to SSH | [GitHub docs](https://docs.github.com/en/authentication/connecting-to-github-with-ssh) |

## Zsh theme and plugins

| Name | Installed by | Install manually |
| --- | --- | --- |
| Powerlevel10k | nothing | `git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/themes/powerlevel10k` |
| zsh-autosuggestions | nothing | `git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions` |
| zsh-syntax-highlighting | `install.sh` | |
| zsh-history-substring-search | `install.sh` | |
| zsh-autopair | `install.sh` | |
| Starship (optional prompt) | nothing | `curl -sS https://starship.rs/install.sh \| sh` |

## Font

JetBrainsMono Nerd Font. The terminal configs and Neovim icons expect it.

- Linux: download from [nerdfonts.com](https://www.nerdfonts.com/font-downloads)
  and unzip into `~/.local/share/fonts`, then `fc-cache -f`
- macOS: `brew install --cask font-jetbrains-mono-nerd-font`

## Neovim

**Python provider** (needed by UltiSnips). The config looks for this
virtualenv first:

```bash
uv venv ~/.local/share/nvim/python-host
uv pip install --python ~/.local/share/nvim/python-host/bin/python pynvim
```

**Language servers.** Each is enabled only if its executable is on `PATH`.

| Language | Server | Install |
| --- | --- | --- |
| Lua | lua-language-server | `brew install lua-language-server` |
| Python | pyright, ruff | `brew install pyright ruff` |
| Bash | bash-language-server | `brew install bash-language-server` |
| YAML | yaml-language-server | `brew install yaml-language-server` |
| Vim script | vim-language-server | `npm install -g vim-language-server` |

All at once:

```bash
brew install lua-language-server pyright ruff bash-language-server yaml-language-server
npm install -g vim-language-server
```

Check with `:checkhealth vim.lsp` and `:checkhealth provider`.

## Optional CLI tools

Aliases and shell config use these when they're installed. See
[MODERN_CLI_TOOLS.md](./MODERN_CLI_TOOLS.md) for how they're used.

| Tool | Replaces | Install |
| --- | --- | --- |
| eza | `ls` | `brew install eza` or `cargo install eza` |
| bat | `cat` | `sudo apt install bat` or `brew install bat` |
| fd | `find` | `sudo apt install fd-find` or `brew install fd` |
| ripgrep | `grep` | `sudo apt install ripgrep` or `brew install ripgrep` |
| fzf | | `sudo apt install fzf` or `brew install fzf` |
| zoxide | `cd` | `brew install zoxide` or `cargo install zoxide` |
| delta | `git diff` pager | `brew install git-delta` or `cargo install git-delta` |
| lazygit | | `brew install lazygit` |
| btop | `top` | `sudo apt install btop` or `brew install btop` |
| dust | `du` | `brew install dust` or `cargo install du-dust` |
| duf | `df` | `sudo apt install duf` or `brew install duf` |
| procs | `ps` | `brew install procs` or `cargo install procs` |
| jq | | `sudo apt install jq` or `brew install jq` |
| tldr | `man` (examples) | `brew install tlrc` |

On Debian/Ubuntu, `bat` installs as `batcat` and `fd` as `fdfind`. Link them
to the usual names if you want the aliases to work:

```bash
mkdir -p ~/.local/bin
ln -s "$(command -v batcat)" ~/.local/bin/bat
ln -s "$(command -v fdfind)" ~/.local/bin/fd
```

## Terminals

All optional. Configs are in `config/<name>/`.

| Terminal | Platform | Config |
| --- | --- | --- |
| Ghostty | Linux, macOS | `config/ghostty/config` (has Linux paths; see README) |
| WezTerm | Linux, macOS | `config/wezterm/` |
| Kitty | Linux, macOS | `config/kitty/` |
| Alacritty | Linux, macOS | `config/alacritty/` |
| iTerm2 | macOS | `config/iterm2/zayan-profile.json` |
