# Dracula

Dracula theme setup ([draculatheme.com](https://draculatheme.com)). Each app's
theme is a separate repo under [github.com/dracula](https://github.com/dracula);
this module automates the shell pieces and documents the manual per-app steps.

## Automated by this module

`install.sh` runs during `./install` / `setup.sh` / `bin/dot`, or standalone:

- Clones `dracula/zsh` and `dracula/zsh-syntax-highlighting` into `~/dracula`,
  pulling updates on every re-run
- Symlinks the theme into oh-my-zsh's custom themes dir
  (`~/.oh-my-zsh/custom/themes`), so `git pull` updates flow straight through
- `oh-my-zsh/zshrc.symlink` sets `ZSH_THEME=dracula`, sources the Dracula
  highlight colors before zgen loads the syntax-highlighting plugin, and sets
  the `DRACULA_*` variables so the prompt layout matches agnoster (user
  context, full working directory, git branch with clean/dirty status)

To update themes on this machine: `~/.dotfiles/dracula/install.sh` (or just
`bin/dot` for everything).

## Manual, one-time per app

**VS Code** — Command Palette (`⌘⇧P`) → `Install Extension` → search
`Dracula Official`. Then pick it in `File → Preferences → Color Theme`.

**iTerm2** — `git clone https://github.com/dracula/iterm.git ~/dracula/iterm`,
then Settings → Profiles → Colors → Color Presets → Import →
`~/dracula/iterm/Dracula.itermcolors`, and select Dracula from the presets.

**JetBrains IDEs** — Settings → Plugins → Marketplace → search `Dracula` →
Install. Then select `Dracula` under Appearance & Behavior → Appearance and
Editor → Color Scheme.

**Vivaldi** — `git clone https://github.com/dracula/vivaldi.git ~/dracula/vivaldi`,
then Settings (`⌘,`) → Themes → Open Theme → `~/dracula/vivaldi/DraculaOfficialTheme.zip`
(or grab it from themes.vivaldi.net).

**Chrome / Firefox / Edge** — install the "Dracula" extension from each
browser's extension store.

**Slack** — Preferences → Theme → Color Mode `Dark` → Custom theme → Import,
and paste:

```
#282A36, #44475A, #50FA7B, #FF5555
```

**Obsidian** — Settings → Appearance → Themes → Manage → search
`Dracula Official` and install it.

## Homebrew

`Brewfile` carries `tap "dracula/install"`, so any cask from the Dracula tap
can be added beneath it (e.g. `cask "dracula-terminal"` for Terminal.app or
`cask "dracula-wallpaper"`).

Note: recent Homebrew versions skip installing from third-party taps until
they are trusted. Before the first `cask "dracula-*"` install, run once:

```sh
brew trust dracula/install
```
