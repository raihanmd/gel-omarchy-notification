# Cool Notification

![Notification card preview](preview.png)

A custom-styled fork of Omarchy's built-in notifications plugin. Grouped stacks,
inline actions, Do Not Disturb, and history all work like upstream; the
notification card itself gets a gradient surface whose colors you control.

Text ink switches between black and the theme's light text automatically based
on the surface brightness, so light cards stay readable without extra config.

## Requirements

- Omarchy 4.5 / 4.6+
- Built-in `omarchy.notifications` plugin (replaced while this fork is enabled)

## Install

### Local clone

```bash
git clone https://github.com/raihanmd/cool-notification.git \
  ~/.config/omarchy/plugins/raihanmd.notifications
omarchy plugin enable raihanmd.notifications
```

If the old notification daemon stays bound, restart the shell once:

```bash
omarchy-restart-shell
```

### From the plugin manager

```bash
omarchy plugin add https://github.com/raihanmd/cool-notification.git --enable
```

Enabling the fork takes over from `omarchy.notifications`; disabling it restores
the stock plugin.

## Change the colors

Add any of these keys under `[notifications]` in
`~/.config/omarchy/shell.toml`:

```toml
[notifications]
card-top      = "#963cf0"
card-bottom   = "#6618c5"
card-glow     = "#f3d8ff"
card-glow-mid = "#dfb5ff"
card-border   = "#4c168c"
card-rim      = "#ffffff"
```

`shell.toml` is watched, so the next notification picks up the change without a
restart.

| Key | Default | Controls |
| --- | --- | --- |
| `card-top` | `#963cf0` | Top color of the surface gradient |
| `card-bottom` | `#6618c5` | Bottom color of the surface gradient |
| `card-glow` | `#f3d8ff` | Core of the top-left glow |
| `card-glow-mid` | `#dfb5ff` | Mid stop of the glow falloff |
| `card-border` | `#4c168c` | Card outline |
| `card-rim` | `#ffffff` | Top and left highlight rim |

Values may be hex (`#rrggbb` or `#rrggbbaa`), `rgb()`/`rgba()`, or a theme token
such as `accent`, `urgent`, or `foreground`.

### Example palettes

Orange:

```toml
[notifications]
card-top      = "#fb923c"
card-bottom   = "#ea580c"
card-glow     = "#ffedd5"
card-glow-mid = "#fed7aa"
card-border   = "#9a3412"
card-rim      = "#ffffff"
```

Green:

```toml
[notifications]
card-top      = "#10b981"
card-bottom   = "#047857"
card-glow     = "#d1fae5"
card-glow-mid = "#6ee7b7"
card-border   = "#065f46"
card-rim      = "#ffffff"
```

Light (text automatically switches to black):

```toml
[notifications]
card-top      = "#f8fafc"
card-bottom   = "#e2e8f0"
card-glow     = "#ffffff"
card-glow-mid = "#ffffff"
card-border   = "#cbd5e1"
card-rim      = "#ffffff"
```

### Text and accent colors

Text color is automatic by default. Pin any role when you want a specific look:

```toml
[notifications]
card-text   = "#101014"   # title, marks, glyphs, close mark
card-body   = "#333333"   # message body
card-muted  = "#666666"   # timestamps, inactive button labels
card-accent = "#2563eb"   # links, key hints, normal-urgency accent
card-urgent = "#dc2626"   # critical-urgency accent
```

Without these keys, dark cards use the theme's notification text and light cards
use black ink; the accent falls back to the theme's `countdown` or `accent`
when readable on the surface.

### Edit the defaults

Change fallback colors in [`CardPalette.qml`](CardPalette.qml), then run
`omarchy-restart-shell`. To change glow or rim opacity instead of hue, edit the
`Commons.Util.alpha(...)` stops in [`Toast.qml`](Toast.qml).

## Files

- `CardPalette.qml` — surface colors, automatic contrast ink, and `shell.toml`
  overrides.
- `Toast.qml` — notification card rendering; consumes `CardPalette`.
- `DeedButton.qml` — action buttons; consumes `CardPalette`.
- Everything else matches the upstream notifications plugin.

## Remove

```bash
omarchy plugin disable raihanmd.notifications
```

This restores `omarchy.notifications`. To delete the fork as well:

```bash
omarchy plugin remove raihanmd.notifications --yes
```

## Credits

Based on Omarchy's built-in `omarchy.notifications` plugin
(<https://github.com/omacom/omarchy>), MIT licensed.
