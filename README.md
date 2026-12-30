# Flynt for tmux

Warm tones. Zero visual noise. - [Flynt](https://flynt-theme.github.io/flynt) for [tmux](https://github.com/tmux/tmux).

![Flynt dark and light](assets/screenshot.png)

## Install

### With TPM (recommended)

Add the plugin to your `~/.tmux.conf` (or `~/.config/tmux/tmux.conf`):

```tmux
set -g @plugin 'flynt-theme/flynt-tmux'
```

Press `prefix + I` to fetch and load the plugin.

#### Configuration

Dark is enabled by default. To switch to the light variant, set `@flynt_variant` before initializing TPM:

```tmux
set -g @flynt_variant 'light'
```

You can also override the default status bar segments:

```tmux
set -g @flynt_status_left ' #S '
set -g @flynt_status_right ' %H:%M '
```

### Manual

Clone this repository and source the variant you want in your `tmux.conf`:

```sh
git clone https://github.com/flynt-theme/flynt-tmux.git ~/.config/tmux/plugins/flynt-tmux
```

```tmux
source-file ~/.config/tmux/plugins/flynt-tmux/themes/flynt-dark.conf
# or
source-file ~/.config/tmux/plugins/flynt-tmux/themes/flynt-light.conf
```

Reload tmux with `tmux source-file ~/.tmux.conf`.

## Building from source

Themes are generated from [`theme.conf.tmpl`](theme.conf.tmpl) using [strike](https://github.com/flynt-theme/strike).

```sh
brew tap flynt-theme/tap && brew install strike
strike build theme.conf.tmpl --out themes/
```

## License

MIT - [Flynt Theme](https://github.com/flynt-theme)
