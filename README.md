# Aurora Notifications

![Aurora notifications card preview](preview.png)

A gradient notification card for Omarchy. The surface is an aurora-style
two-stop gradient with a soft bloom in the top-left corner and a rim light
along the top and left edges, drawn in your theme's own colors or any palette
you pick.

Everything else is upstream behaviour, unchanged: grouped stacks, inline
actions on hover, Do Not Disturb, notification history, markup, and icon
detection.

## Install

```bash
omarchy plugin add https://github.com/raihanmd/cool-notification.git --enable
```

Restart the shell once if the stock notification daemon keeps the seat:

```bash
omarchy-restart-shell
```

While enabled it takes over from `omarchy.notifications`, which Omarchy
disables for you (recorded in `disabledPlugins`). Disabling it puts the stock
card back.

## Usage

Nothing to configure. Send a notification and the card appears as usual.

## Colors

The card surface reads six keys from the `[notifications]` section of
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

That file is watched, so the next notification shows the new colors without a
restart. Leave a key out to keep its default.

| Key | Default | Controls |
| --- | --- | --- |
| `card-top` | `#963cf0` | Top of the surface gradient |
| `card-bottom` | `#6618c5` | Bottom of the surface gradient |
| `card-glow` | `#f3d8ff` | Bloom color in the top-left corner |
| `card-glow-mid` | `#dfb5ff` | Middle stop of the bloom falloff |
| `card-border` | `#4c168c` | Card outline |
| `card-rim` | `#ffffff` | Rim light on the top and left edges |

Values accept hex (`#rrggbb` or `#rrggbbaa`), `rgb()`/`rgba()`, or a theme
token name such as `accent`, `urgent`, or `foreground`.

### Text ink

Text picks its own color per card: a bright surface gets near-black ink, a dark
surface keeps the theme's light notification text. The choice is made on
contrast against the gradient midpoint, so light palettes stay readable with no
extra setup.

Pin any role when you want a specific look instead:

```toml
[notifications]
card-text   = "#101014"   # title, glyphs, close mark
card-body   = "#333333"   # message body
card-muted  = "#666666"   # timestamps, inactive button labels
card-accent = "#2563eb"   # links, key hints, normal-urgency accent
card-urgent = "#dc2626"   # critical-urgency accent
```

### Example palettes

```toml
# Orange
[notifications]
card-top      = "#fb923c"
card-bottom   = "#ea580c"
card-glow     = "#ffedd5"
card-glow-mid = "#fed7aa"
card-border   = "#9a3412"
```

```toml
# Green
[notifications]
card-top      = "#10b981"
card-bottom   = "#047857"
card-glow     = "#d1fae5"
card-glow-mid = "#6ee7b7"
card-border   = "#065f46"
```

```toml
# Light, text switches to black automatically
[notifications]
card-top      = "#f8fafc"
card-bottom   = "#e2e8f0"
card-glow     = "#ffffff"
card-glow-mid = "#ffffff"
card-border   = "#cbd5e1"
```

### Change the built-in defaults

Edit the fallback values in [`CardPalette.qml`](CardPalette.qml) and run
`omarchy-restart-shell`. To change bloom or rim opacity instead of hue, adjust
the `Commons.Util.alpha(...)` stops in [`Toast.qml`](Toast.qml).

## Dependencies

None. Pure QML running inside `omarchy-shell`; no extra process, binary,
package, or network access.

## Files

- `CardPalette.qml` — surface colors, automatic contrast ink, `shell.toml`
  overrides.
- `Toast.qml` — notification card rendering.
- `DeedButton.qml` — inline action buttons.
- `Service.qml`, `Store.js`, `Markup.js`, `Detect.js`, `Delivery.js`,
  `Icons.js`, `Layout.js`, `Security.js` — upstream notification daemon.

## Remove

```bash
omarchy plugin disable raihanmd.notifications
```

That restores `omarchy.notifications`. To delete the plugin files too:

```bash
omarchy plugin remove raihanmd.notifications --yes
```

Your `shell.toml` is only read, never written, so any color keys you added stay
behind and are simply ignored once the plugin is gone.

## License

MIT. Based on Omarchy's built-in `omarchy.notifications` plugin
(<https://github.com/omacom/omarchy>), MIT licensed.
