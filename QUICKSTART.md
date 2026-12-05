# Quick start

The shortest path to a working setup on a fresh Linux machine. For macOS, or
for an explanation of each step, see the [README](./README.md).

## 1. Install the basics

```bash
sudo apt install git zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

Make sure your SSH key is added to GitHub. The repo's `.gitconfig` sends all
GitHub traffic over SSH.

## 2. Clone and install

```bash
git clone git@github.com:Zayan-Mohamed/dot_files.git ~/dot_files
~/dot_files/scripts/install.sh
```

`install.sh` deletes existing files at each link target without backing them
up. Copy anything you want to keep (`~/.zshrc`, `~/.gitconfig`,
`~/.config/nvim`) first.

## 3. Install what the scripts don't

`.zshrc` uses Powerlevel10k and zsh-autosuggestions, which `install.sh` does
not install:

```bash
ZSH_CUSTOM=${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$ZSH_CUSTOM/themes/powerlevel10k"
git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
```

## 4. Start a new shell and check

```bash
exec zsh
~/scripts/health_check.sh
~/scripts/check_tools.sh
```

Open `nvim` once to let it install its plugins. Language servers and the
Python provider are covered in [DEPENDENCIES.md](./DEPENDENCIES.md).

## Aliases

Defined in `shell/linux_aliases.sh` (linked to `~/.aliases`). Run `alias` to
list everything.

| Alias | Runs |
| --- | --- |
| `ll` / `la` / `lt` | `eza` long list / all files / sorted by modified time |
| `..` / `...` | `cd ..` / `cd ../..` |
| `cat` | `bat --style=plain --paging=never` |
| `gs` / `ga` / `gc "msg"` | `git status` / `git add` / `git commit -m "msg"` |
| `gp` / `gpl` | `git push` / `git pull` |
| `glog` | `git log --oneline -10` |
| `dps` | `docker ps` |
| `dcu` / `dcd` / `dcl` | `docker-compose up -d` / `down` / `logs -f` |
| `reload` | `source ~/.zshrc` |
| `sysupdate` | `apt update && apt upgrade -y && apt autoremove -y` (Debian/Ubuntu) |
| `cleanup` | `apt autoremove && apt clean` (Debian/Ubuntu) |

## Where things are

| File | Edit to change |
| --- | --- |
| `~/.zshrc` | Shell setup, plugins, prompt |
| `~/.aliases` | Aliases |
| `~/.gitconfig` | Git settings |
| `~/.config/nvim/` | Neovim |
| `~/.config/starship.toml` | Starship prompt |
| `~/.p10k.zsh` | Powerlevel10k prompt (or run `p10k configure`) |
| `~/.config/{ghostty,kitty,alacritty,wezterm}/` | Terminals |

These are symlinks into `~/dot_files`, so changes show up in the repo
immediately. Commit them from there.

## If something is wrong

- Broken links: run `~/dot_files/scripts/install.sh` again.
- Missing Zsh plugins: run `~/dot_files/scripts/install_zsh_plugins.sh`, then
  repeat step 3.
- Neovim errors: run `:checkhealth` inside Neovim, and see Troubleshooting in
  the [README](./README.md#troubleshooting).
- `Permission denied` running a script: `chmod +x ~/dot_files/scripts/*.sh`.
