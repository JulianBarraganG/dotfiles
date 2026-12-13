# Dotfiles

Managed with [GNU Stow](https://www.gnu.org/software/stow/). Each top-level folder is a package whose
contents mirror `~`, so `stow <pkg>` symlinks them into place.

| Package | Links to |
|---------|----------|
| `nvim`  | `~/.config/nvim` |
| `tmux`  | `~/.config/tmux` |

## New machine

```bash
sudo apt install stow git tmux neovim
git clone https://github.com/<you>/dotfiles ~/dotfiles
cd ~/dotfiles && stow nvim tmux
git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm   # then prefix+I in tmux
```

Stow refuses to overwrite real files: move any existing `~/.config/nvim` or `~/.config/tmux` aside first.

## Machine-local config

Not in this repo, loaded if present:

- tmux: `~/.config/tmux-local/tmux.conf`

## Day to day

Edit files in place (they are symlinks into this repo), then commit and push. On other machines, `git pull`.
After adding a new file to a package, run `stow -R <pkg>`.
