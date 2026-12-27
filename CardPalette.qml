// Card surface and text colours for the notification popup.
//
// Surface defaults can be changed below or overridden under [notifications]
// in ~/.config/omarchy/shell.toml:
//
//   [notifications]
//   card-top       = "#963cf0"
//   card-bottom    = "#6618c5"
//   card-glow      = "#f3d8ff"
//   card-glow-mid  = "#dfb5ff"
//   card-border    = "#4c168c"
//   card-rim       = "#ffffff"
//
// Text picks black or light ink automatically from the surface colour, so a
// bright card gets black text and a dark card keeps the theme's light text.
// Every text role can be pinned explicitly:
//
//   card-text    = "#101014"   # title, marks, glyphs, close mark
//   card-body    = "#..."      # message body
//   card-muted   = "#..."      # timestamps, inactive button labels
//   card-accent  = "#..."      # links, key hints, normal-urgency accent
//   card-urgent  = "#..."      # critical-urgency accent
//
// Values may be hex ("#rrggbb" or "#rrggbbaa"), rgb()/rgba(), or a theme token
// such as "accent", "urgent", or "foreground".

import QtQuick
import qs.Commons as Commons

QtObject {
  id: palette

  readonly property color ink: "#101014"

  function colorToken(key, fallback) {
    var value = Commons.Color.shellValues["notifications." + key]
    if (typeof value !== "string" || value.length === 0) return fallback
    return Commons.Color.flatColor(value, fallback)
  }

  function contrast(a, b) {
    var la = Commons.Util.luminance(a)
    var lb = Commons.Util.luminance(b)
    return (Math.max(la, lb) + 0.05) / (Math.min(la, lb) + 0.05)
  }

  function readable(candidate, fallback, minimum) {
    return contrast(candidate, surface) >= (minimum || 3) ? candidate : fallback
  }

  readonly property color cardTop: colorToken("card-top", "#963cf0")
  readonly property color cardBottom: colorToken("card-bottom", "#6618c5")
  readonly property color cardGlow: colorToken("card-glow", "#f3d8ff")
  readonly property color cardGlowMid: colorToken("card-glow-mid", "#dfb5ff")
  readonly property color cardBorder: colorToken("card-border", "#4c168c")
  readonly property color cardRim: colorToken("card-rim", "#ffffff")

  // Midpoint of the surface gradient, used for contrast decisions.
  readonly property color surface: Commons.Util.mix(cardTop, cardBottom, 0.5)

  readonly property color autoText:
    contrast(ink, surface) >= contrast(Commons.Color.notifications.text, surface)
      ? ink
      : Commons.Color.notifications.text

  readonly property color text: colorToken("card-text", autoText)
  readonly property bool darkInk: Commons.Util.luminance(text) < 0.45

  readonly property color bodyText: colorToken("card-body",
    darkInk ? Commons.Util.alpha(text, 0.82) : Qt.darker(text, 1.15))

  readonly property color mutedText: colorToken("card-muted",
    darkInk ? Commons.Util.alpha(text, 0.6) : Qt.darker(text, 1.4))

  readonly property color accent: colorToken("card-accent",
    readable(Commons.Color.notifications.countdown,
      readable(Commons.Color.accent, text)))

  readonly property color urgent: colorToken("card-urgent",
    readable(Commons.Color.urgent, text))
}
