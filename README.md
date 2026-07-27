# tmux-redhat

A Red Hat branded status bar theme for tmux. White status bar with pill-in-pill tabs using the [official Red Hat brand color palette](https://www.redhat.com/en/about/brand/standards/color).

![tmux-redhat screenshot](screenshot.png)

## Features

- Clean white status bar with Red Hat fedora icon
- Active tab: red-50 number badge with red-60 title area
- Inactive tabs: gray-70 number badge with gray-80 title area
- Pill-in-pill design with powerline round separators
- Pane title truncation with ellipsis
- Zero dependencies (no other tmux plugins required)

## Requirements

- tmux 3.2+
- A true color terminal (Kitty, iTerm2, Alacritty, WezTerm, etc.)
- A [Nerd Font](https://www.nerdfonts.com/) (for the fedora icon and powerline separators)

## Install

### With [TPM](https://github.com/tmux-plugins/tpm)

Add to your `.tmux.conf`:

```tmux
set -g @plugin 'riccardo-forina/tmux-redhat'
```

Then press `prefix + I` to install.

### Manual

Clone the repo and source the script:

```bash
git clone https://github.com/riccardo-forina/tmux-redhat.git ~/.tmux/themes/tmux-redhat
```

Add to your `.tmux.conf`:

```tmux
run-shell ~/.tmux/themes/tmux-redhat/redhat.tmux
```

## Configuration

Set these options **before** the plugin loads in your `.tmux.conf`:

| Option | Default | Description |
|--------|---------|-------------|
| `@redhat_icon` | `󱄛` (Nerd Font fedora) | Icon shown in the status bar left section |
| `@redhat_title_max_len` | `25` | Max characters for pane titles before truncation |

Example:

```tmux
set -g @redhat_title_max_len 30
set -g @plugin 'riccardo-forina/tmux-redhat'
```

### Without a Nerd Font

If you don't have a Nerd Font, override the icon:

```tmux
set -g @redhat_icon 'RH'
```

## Colors

All colors come from the [Red Hat brand palette](https://www.redhat.com/en/about/brand/standards/color):

| Element | Color | Token |
|---------|-------|-------|
| Status bar background | `#FFFFFF` | white |
| Active tab badge | `#EE0000` | red-50 |
| Active tab title | `#A60000` | red-60 |
| Inactive tab badge | `#383838` | gray-70 |
| Inactive tab title | `#292929` | gray-80 |
| Inactive tab text | `#F2F2F2` | gray-10 |
| Active pane border | `#A60000` | red-60 |

## License

[MIT](LICENSE)
