#!/bin/sh
#
# Dracula theme bootstrap.
#
# Clones (or updates) the Dracula theme repos into ~/dracula and links
# the zsh pieces into oh-my-zsh. Idempotent: re-run via ./install,
# setup.sh, bin/dot, or directly to pull theme updates.

set -e

DRACULA_ROOT="$HOME/dracula"
# Hardcode to match the path exported in oh-my-zsh/zshrc.symlink; an
# inherited $ZSH may point at zgen's oh-my-zsh clone instead.
ZSH_ROOT="$HOME/.oh-my-zsh"
ZSH_CUSTOM="$ZSH_ROOT/custom"

clone_or_update () {
  repo="$1"
  repo_dir="$DRACULA_ROOT/$repo"

  if [ -d "$repo_dir/.git" ]; then
    echo "› git pull dracula/$repo"
    git -C "$repo_dir" pull --ff-only
  else
    echo "› git clone dracula/$repo"
    mkdir -p "$DRACULA_ROOT"
    git clone "https://github.com/dracula/$repo.git" "$repo_dir"
  fi
}

clone_or_update zsh
clone_or_update zsh-syntax-highlighting

# Link into $ZSH_CUSTOM/themes (not $ZSH/themes) so the links survive
# oh-my-zsh updates; symlinks rather than copies so the git pulls above
# update the live theme.
mkdir -p "$ZSH_CUSTOM/themes"
ln -sfn "$DRACULA_ROOT/zsh/dracula.zsh-theme" "$ZSH_CUSTOM/themes/dracula.zsh-theme"
ln -sfn "$DRACULA_ROOT/zsh/lib" "$ZSH_CUSTOM/themes/lib"

echo "› dracula zsh theme installed (ZSH_THEME=dracula in ~/.zshrc)"
