# Gel Notifications

![Gel notification cards](preview.png)

Notification cards for Omarchy with a gel surface: a vertical gradient, a gloss
highlight in the top-left corner, and a darker underside that reads as volume.
The rest of the daemon is upstream — grouped stacks, inline actions, Do Not
Disturb, history, markup, icon detection.

## Install

```bash
omarchy plugin add https://github.com/raihanmd/gel-omarchy-notification.git --enable
```

If the stock notification daemon keeps the seat, restart the shell once:

```bash
omarchy-restart-shell
```

The plugin declares `omarchy.clonedFrom: omarchy.notifications`, so enabling it
disables the stock daemon for you and disabling it brings it back.

## Colors

Six keys under `[notifications]` in `~/.config/omarchy/shell.toml`:

```toml
[notifications]
card-top      = "#963cf0"
card-bottom   = "#6618c5"
card-glow     = "#f3d8ff"
card-glow-mid = "#dfb5ff"
card-border   = "#4c168c"
card-rim      = "#ffffff"
```

The file is watched, so the next notification uses the new values with no
restart. Omit a key to keep its default.

| Key | Default | Controls |
| --- | --- | --- |
| `card-top` | `#963cf0` | Top of the surface gradient |
| `card-bottom` | `#6618c5` | Bottom of the surface gradient |
| `card-glow` | `#f3d8ff` | Gloss highlight, top-left |
| `card-glow-mid` | `#dfb5ff` | Middle stop of the highlight falloff |
| `card-border` | `#4c168c` | Card outline, darker than the surface |
| `card-rim` | `#ffffff` | Rim light along the top and left edges |

Values accept hex (`#rrggbb`, `#rrggbbaa`), `rgb()`/`rgba()`, or a theme token
name such as `accent`, `urgent`, or `foreground`.

### Palettes

Burgundy:

```toml
[notifications]
card-top      = "#8a2338"
card-bottom   = "#4a0f1f"
card-glow     = "#f6d3da"
card-glow-mid = "#d99aa8"
card-border   = "#2e0812"
```

Silver:

```toml
[notifications]
card-top      = "#eef1f6"
card-bottom   = "#b7bfcd"
card-glow     = "#ffffff"
card-glow-mid = "#f6f8fc"
card-border   = "#8d97a8"
```

Orange:

```toml
[notifications]
card-top      = "#ff8a3d"
card-bottom   = "#d94f00"
card-glow     = "#ffe4c9"
card-glow-mid = "#ffc79b"
card-border   = "#8f3200"
```

### Text

Ink is chosen per card: a bright surface gets near-black text, a dark surface
keeps the theme's light notification text. The decision is a contrast check
against the gradient midpoint, so pale palettes stay readable with no extra
configuration.

Pin any text role instead:

```toml
[notifications]
card-text   = "#101014"   # title, glyphs, close mark
card-body   = "#333333"   # message body
card-muted  = "#666666"   # timestamps, inactive button labels
card-accent = "#2563eb"   # links, key hints, normal-urgency accent
card-urgent = "#dc2626"   # critical-urgency accent
```

### Defaults

The fallback values live in [`CardPalette.qml`](CardPalette.qml). Edit them and
run `omarchy-restart-shell`. The gloss and rim opacity are the
`Commons.Util.alpha(...)` stops in [`Toast.qml`](Toast.qml); change those to
make the highlight stronger or softer.

## Dependencies

None. QML running inside `omarchy-shell` — no second process, no packages, no
network access.

## Files

- `CardPalette.qml` — surface colors, contrast-based ink, `shell.toml`
  overrides.
- `Toast.qml` — card rendering.
- `DeedButton.qml` — inline action buttons.
- `Service.qml`, `Store.js`, `Markup.js`, `Detect.js`, `Delivery.js`,
  `Icons.js`, `Layout.js`, `Security.js` — upstream notification daemon.

## Remove

```bash
omarchy plugin disable raihanmd.notifications
```

That restores `omarchy.notifications`. To delete the files as well:

```bash
omarchy plugin remove raihanmd.notifications --yes
```

`shell.toml` is read, never written, so color keys you added stay in the file
and are simply ignored once the plugin is gone.

## License

MIT. Derived from Omarchy's built-in `omarchy.notifications`
(<https://github.com/omacom/omarchy>), MIT licensed.
