---
name: Discord Bot
description: A Discord bot and its admin portal in one process, styled as a graphite instrument panel with one ember accent.
colors:
  ember: "#e6602b"
  ember-hover: "#f2703a"
  ember-fill: "#c9501f"
  ember-fill-hover: "#b8461a"
  ember-fill-active: "#a33d15"
  ember-muted: "rgba(230, 96, 43, 0.14)"
  signal-blue: "#3d9ad6"
  signal-blue-fill: "#257ab1"
  signal-blue-muted: "rgba(61, 154, 214, 0.16)"
  violet: "#9b7bea"
  graphite-ground: "#0f1114"
  graphite-raised: "#16191d"
  graphite-tertiary: "#1c2025"
  graphite-hover: "#23282e"
  graphite-inset: "#0b0d0f"
  bone: "#e7e4df"
  ash: "#a09c96"
  smoke: "#8b8883"
  text-inverse: "#ffffff"
  hairline: "rgba(255, 255, 255, 0.08)"
  hairline-soft: "rgba(255, 255, 255, 0.05)"
  hairline-strong: "rgba(255, 255, 255, 0.14)"
  hairline-hover: "rgba(255, 255, 255, 0.24)"
  success: "#2fbf7f"
  success-fill: "#208357"
  warning: "#f0a323"
  on-warning: "#1a1205"
  error: "#f25a5a"
  error-fill: "#d13a3a"
  info: "#2fb3cc"
  info-fill: "#217f91"
  discord-blurple: "#5865f2"
  dusk-paper: "#ebe6e2"
  dusk-raised: "#f6f3f0"
  dusk-plum-ink: "#3f1a3b"
  dusk-mauve: "#5d4672"
  dusk-plum: "#614978"
  dusk-rose: "#a8284b"
  dusk-hairline: "rgba(63, 26, 59, 0.14)"
typography:
  display:
    fontFamily: "Bricolage Grotesque, Segoe UI Variable Display, Segoe UI, -apple-system, BlinkMacSystemFont, sans-serif"
    fontSize: "clamp(2.25rem, 1.6rem + 2.2vw, 3.25rem)"
    fontWeight: 700
    lineHeight: 1.02
    letterSpacing: "-0.03em"
  headline:
    fontFamily: "Bricolage Grotesque, Segoe UI Variable Display, Segoe UI, -apple-system, BlinkMacSystemFont, sans-serif"
    fontSize: "clamp(1.625rem, 1.3rem + 1.1vw, 2.125rem)"
    fontWeight: 700
    lineHeight: 1.1
    letterSpacing: "-0.02em"
  title:
    fontFamily: "Bricolage Grotesque, Segoe UI Variable Display, Segoe UI, -apple-system, BlinkMacSystemFont, sans-serif"
    fontSize: "1.375rem"
    fontWeight: 600
    lineHeight: 1.25
    letterSpacing: "-0.015em"
  card-title:
    fontFamily: "Bricolage Grotesque, Segoe UI Variable Display, Segoe UI, -apple-system, BlinkMacSystemFont, sans-serif"
    fontSize: "0.9375rem"
    fontWeight: 600
    letterSpacing: "-0.005em"
  body:
    fontFamily: "DM Sans, -apple-system, BlinkMacSystemFont, Segoe UI, Roboto, Helvetica Neue, Arial, sans-serif"
    fontSize: "0.875rem"
    fontWeight: 400
    lineHeight: 1.5
  label:
    fontFamily: "DM Sans, -apple-system, BlinkMacSystemFont, Segoe UI, Roboto, Helvetica Neue, Arial, sans-serif"
    fontSize: "0.6875rem"
    fontWeight: 600
    lineHeight: 1.2
    letterSpacing: "0.04em"
  mono:
    fontFamily: "JetBrains Mono, ui-monospace, SFMono-Regular, SF Mono, Menlo, Consolas, Liberation Mono, monospace"
    fontSize: "0.75rem"
    fontWeight: 400
    fontFeature: "\"calt\" 0, \"tnum\" 1"
  landing-hero:
    fontFamily: "Bricolage Grotesque, Segoe UI Variable Display, Segoe UI, -apple-system, BlinkMacSystemFont, sans-serif"
    fontSize: "clamp(2.5rem, 1.2rem + 4.6vw, 4.75rem)"
    fontWeight: 700
    lineHeight: 1.02
    letterSpacing: "-0.035em"
  landing-section:
    fontFamily: "Bricolage Grotesque, Segoe UI Variable Display, Segoe UI, -apple-system, BlinkMacSystemFont, sans-serif"
    fontSize: "clamp(1.875rem, 1.3rem + 2vw, 2.75rem)"
    fontWeight: 700
    lineHeight: 1.08
    letterSpacing: "-0.03em"
  landing-lede:
    fontFamily: "DM Sans, -apple-system, BlinkMacSystemFont, Segoe UI, Roboto, Helvetica Neue, Arial, sans-serif"
    fontSize: "clamp(1.0625rem, 0.95rem + 0.4vw, 1.25rem)"
    fontWeight: 400
    lineHeight: 1.55
rounded:
  xs: "3px"
  sm: "4px"
  md: "6px"
  lg: "10px"
  xl: "14px"
  pill: "999px"
spacing:
  hairline: "1px"
  control-x: "14px"
  card: "20px"
  cell: "24px"
  section: "96px"
  section-lg: "128px"
components:
  button-primary:
    backgroundColor: "{colors.ember-fill}"
    textColor: "{colors.text-inverse}"
    typography: "{typography.label}"
    rounded: "{rounded.md}"
    padding: "8px 14px"
    height: "38px"
  button-primary-hover:
    backgroundColor: "{colors.ember-fill-hover}"
  button-primary-active:
    backgroundColor: "{colors.ember-fill-active}"
  button-secondary:
    backgroundColor: "{colors.graphite-tertiary}"
    textColor: "{colors.bone}"
    rounded: "{rounded.md}"
    padding: "8px 14px"
    height: "38px"
  button-secondary-hover:
    backgroundColor: "{colors.graphite-hover}"
  button-accent:
    backgroundColor: "{colors.signal-blue-fill}"
    textColor: "{colors.text-inverse}"
    rounded: "{rounded.md}"
    padding: "8px 14px"
  button-danger:
    backgroundColor: "{colors.error-fill}"
    textColor: "{colors.text-inverse}"
    rounded: "{rounded.md}"
    padding: "8px 14px"
  button-ghost:
    textColor: "{colors.ash}"
    rounded: "{rounded.md}"
    padding: "8px 14px"
  button-ghost-hover:
    backgroundColor: "{colors.graphite-hover}"
    textColor: "{colors.bone}"
  card:
    backgroundColor: "{colors.graphite-raised}"
    rounded: "{rounded.lg}"
    padding: "{spacing.card}"
  input:
    backgroundColor: "{colors.graphite-inset}"
    textColor: "{colors.bone}"
    typography: "{typography.body}"
    rounded: "{rounded.md}"
    padding: "8px 12px"
    height: "38px"
  badge:
    backgroundColor: "{colors.graphite-tertiary}"
    textColor: "{colors.ash}"
    typography: "{typography.label}"
    rounded: "{rounded.sm}"
    padding: "3px 8px"
  badge-orange:
    backgroundColor: "{colors.ember-muted}"
    textColor: "{colors.ember}"
    rounded: "{rounded.sm}"
  nav-link:
    textColor: "{colors.ash}"
    rounded: "{rounded.md}"
    padding: "8px 12px"
  kbd:
    backgroundColor: "{colors.graphite-tertiary}"
    textColor: "{colors.smoke}"
    rounded: "{rounded.sm}"
    padding: "2px 6px"
  landing-button-primary:
    backgroundColor: "{colors.ember-fill}"
    textColor: "{colors.text-inverse}"
    rounded: "{rounded.lg}"
    padding: "0 20px"
    height: "44px"
  landing-button-primary-hover:
    backgroundColor: "{colors.ember-fill-hover}"
  landing-button-secondary:
    textColor: "{colors.bone}"
    rounded: "{rounded.lg}"
    padding: "0 20px"
    height: "44px"
  landing-frame:
    backgroundColor: "{colors.graphite-raised}"
    rounded: "{rounded.xl}"
    padding: "6px"
  landing-cell:
    backgroundColor: "{colors.graphite-ground}"
    padding: "{spacing.cell}"
  landing-command:
    backgroundColor: "{colors.ember-muted}"
    textColor: "{colors.ember}"
    typography: "{typography.mono}"
    rounded: "{rounded.md}"
    padding: "5px 7px"
  landing-tab-selected:
    backgroundColor: "{colors.graphite-raised}"
    textColor: "{colors.bone}"
    padding: "18px 20px"
---

# Design System: Discord Bot

## Overview

**Creative North Star: "The Instrument Panel"**

The portal is a console you operate, not a brochure you read. A cool graphite canvas carries hairline rules instead of boxes, measured values sit in a monospace with tabular numerals, and a single ember accent marks whatever is selected, active or primary. Signal blue is demoted to links, information and focus. Nothing else takes colour unless it carries a status. A fine film grain (3.5% in Graphite, 5% in Purple Dusk) lies over the whole canvas as the one texture in the system and takes no pointer events.

Density is admin-tool density: 13px controls, 14px body, 38px control height, 10px panels on a 6px control radius. Depth is a 1px inner highlight on every panel and layered shadows only on things that float. Two themes remap one token set: Graphite (dark, `:root`, the default) and Purple Dusk (warm paper with plum ink, `[data-theme="purple-dusk"]`), where ember becomes plum and blue becomes rose so every component keeps its meaning. Every token is published as an RGB triplet too, so Tailwind opacity modifiers follow the active theme.

The public landing page (`/landing`) is one surface inside this system, not a second world. It runs the same tokens, faces and themes at a larger, more spacious scale, and its spectacle is the product's own interface: real portal screenshots, one per theme, in a hairline window.

**Key Characteristics:**
- One ember accent for selected and primary; blue for links, information and focus.
- Hairline low-alpha rules that read the same on every surface.
- Measured things are monospaced with tabular numerals.
- Restrained radius: controls 6px, panels 10px, hero panels 14px, only pills fully round.
- Flat panels with a 1px inner highlight; shadows only on floating layers.
- Self-hosted variable faces (Bricolage Grotesque, DM Sans, JetBrains Mono); no third-party font request.
- Dark-first, theme-capable; both themes hold WCAG AA; reduced motion honoured everywhere.

## Colors

A near-neutral graphite ground with warm bone text, lit by one ember accent and a quieter signal blue; the light theme swaps in warm paper and plum.

### Primary
- **Ember** (#e6602b): the ink of selection. Active sidebar rule, selected tab indicators, accent text, orange badges, landing slash-command chips. As a text colour it is the bright ink, never a fill.
- **Ember Fill** (#c9501f, hover #b8461a, active #a33d15): the darker ember that sits behind white text. Primary buttons on every surface, solid orange badges, text selection tint. `bg-accent-orange` resolves to the fill, `text-accent-orange` to the ink.
- **Ember Muted** (14% ember): the tint behind ember ink, for chips and soft badges.

### Secondary
- **Signal Blue** (#3d9ad6, fill #257ab1): links, information, and the focus colour (`--color-border-focus`). Focused inputs take a blue border and a 3px blue-muted ring. In-sentence links are underlined at 50% blue so colour is never the only cue.

### Tertiary
- **Violet** (#9b7bea, fill #8058e4): a category colour for purple badges only.

### Neutral
- **Graphite Ground** (#0f1114): the page canvas (`bg-bg-primary`); also the landing cell fill, so hairline grids read as rules cut into the canvas.
- **Graphite Raised** (#16191d): cards, panels, the landing screenshot frame and the selected feature tab.
- **Graphite Tertiary** (#1c2025): secondary buttons, badges, kbd keys.
- **Graphite Hover** (#23282e): hover fill, scrollbar thumb.
- **Graphite Inset** (#0b0d0f): input wells, below the ground.
- **Bone** (#e7e4df): primary text. **Ash** (#a09c96): secondary text, nav links at rest. **Smoke** (#8b8883): tertiary text, captions, footnotes, stack roles.
- **Hairlines** (white at 5%, 8%, 14% and 24%): soft dividers, the default rule, input and secondary-button strokes, and hover strokes.
- **Status inks** success (#2fbf7f), warning (#f0a323, with #1a1205 text on its fill), error (#f25a5a), info (#2fb3cc), each with a darker fill for white text and 12% tints.
- **Discord Blurple** (#5865f2): the Discord OAuth button only.

### Purple Dusk (light theme)
- **Dusk Paper** (#ebe6e2) ground, **Dusk Raised** (#f6f3f0) panels, **Plum Ink** (#3f1a3b) text, **Mauve** (#5d4672) secondary text, **Plum** (#614978) in the ember slot, **Rose** (#a8284b) in the blue slot, plum hairlines at 14%. Shadows turn warm brown and lighter.

### Named Rules
**The One Voice Rule.** Ember means selected, active or primary, and nothing else. If an element is not one of those, it is not ember.

**The Ink and Fill Rule.** A colour used as text is the ink token; a colour behind white text is the `-fill` token. Never put white text on the ink, never set text in the fill. Every pairing is held to 4.5:1 in both themes by `DesignTokenContrastTests`.

**The Same Meaning Rule.** A theme remaps values, never roles. Purple Dusk's plum sits in the ember slot and does the ember job.

## Typography

**Display Font:** Bricolage Grotesque (with Segoe UI Variable Display, Segoe UI, system sans)
**Body Font:** DM Sans (with the system sans stack)
**Label/Mono Font:** JetBrains Mono (with ui-monospace, SF Mono, Menlo, Consolas)

**Character:** A tight, slightly quirky grotesque for headings against a calm geometric body; the mono is the instrument readout. All three are self-hosted variable WOFF2 in `wwwroot/fonts/`, Latin and Latin Extended subsets, with the Latin DM Sans and Bricolage files preloaded.

### Hierarchy
- **Display** (700, clamp 36 to 52px, 1.02, -0.03em): page-level statements in the portal.
- **Headline** (700, clamp 26 to 34px, 1.1, -0.02em): page titles (`text-h1`); `text-h2` steps down to clamp 22 to 28px.
- **Title** (600, 22px, 1.25, -0.015em): section heads (`text-h3`); h4 18px, h5 16px, h6 14px, all 600.
- **Card Title** (Bricolage 600, 15px, -0.005em): card headers.
- **Body** (DM Sans 400, 14px, 1.5): tables, forms, descriptions. Buttons are 13px 600 at +0.01em.
- **Label** (DM Sans 600, 11px, +0.04em, uppercase, tabular): badges. Mono group labels in the sidebar use JetBrains Mono 11px at +0.12em uppercase.
- **Mono** (JetBrains Mono, 12px, contextual alternates off): IDs, versions, latency, counts, slash commands, the landing stack roles.
- **Landing Hero** (Bricolage 700, clamp 40 to 76px, 1.02, -0.035em, balanced): the landing headline only.
- **Landing Section** (Bricolage 700, clamp 30 to 44px, 1.08, -0.03em): landing section heads.
- **Landing Lede** (DM Sans, clamp 17 to 20px, 1.55, pretty wrapping): the hero sub; section intros use 18px relaxed.

### Named Rules
**The Measured Mono Rule.** Anything measured or typed (IDs, versions, counts, latency, slash commands) is set in JetBrains Mono with tabular numerals. Prose never is.

**The Display Heads Rule.** Every h1 to h6 speaks in Bricolage Grotesque with negative tracking and balanced wrapping; everything else is DM Sans.

## Layout

The portal is an application shell: a full-height sidebar rail (260px, 68px collapsed), a 56px top bar that starts where the rail ends, and content capped at 1440px. Spacing follows Tailwind's 4px scale; cards pad 20px with 14px by 20px headers. Under `pointer: coarse` controls, tabs and form fields grow to 44px and inputs to 16px text; `viewport-fit=cover` with `--safe-*` insets keeps the shell clear of notches. Tables collapse to cards on small screens.

The landing page is a single centred column at `max-w-6xl` (72rem) with 16, 24 and 32px gutters at base, sm and lg. Sections are separated by 96px (128px from sm up) of air, not by rules. The hero is centred text with the screenshot starting inside the first viewport; the features section is a two-column tab list (up to 22rem) beside its panel from lg, stacked below. Hairline grids run 1, 2 and 4 columns (features) and 2, 3 and 5 (stack). A sticky 64px header with an 80% ground backdrop blur and a bottom hairline holds the wordmark, section links (md up) and the actions.

## Elevation & Depth

Panels are flat on the canvas, separated by a hairline and lifted only by a 1px inner top highlight. Layered shadows appear on things that float (menus, popovers, toasts, modals, the mobile drawer) and on a hovered interactive card. Purple Dusk swaps the black shadows for warm brown ones at lower strength.

### Shadow Vocabulary
- **Surface Highlight** (`inset 0 1px 0 0 rgba(255, 255, 255, 0.035)`): every panel and the secondary button.
- **Small** (`0 1px 2px rgba(0,0,0,.28), 0 1px 1px rgba(0,0,0,.18)`): the active pill.
- **Medium** (`0 2px 4px rgba(0,0,0,.24), 0 6px 14px -4px rgba(0,0,0,.38)`): hovered or elevated card.
- **Large** (`0 4px 8px rgba(0,0,0,.24), 0 16px 32px -8px rgba(0,0,0,.48)`): menus, popovers, toasts.
- **Extra Large** (`0 8px 16px rgba(0,0,0,.28), 0 32px 64px -12px rgba(0,0,0,.58)`): modals and the mobile drawer.
- **Pressed Fill** (`inset 0 1px 0 rgba(255,255,255,.16), 0 1px 2px rgba(0,0,0,.25)`): primary, accent and danger buttons; pressing swaps to `inset 0 2px 3px rgba(0,0,0,.25)`.
- **Landing Frame** (`0 1px 0 rgba(255,255,255,.04) inset, 0 24px 48px -12px rgba(0,0,0,.35), 0 8px 16px -8px rgba(0,0,0,.25)`): the screenshot window.
- **Landing Ember Glow** (radial ember at 55% to transparent, blurred 40px, behind the hero frame only): dark theme only; hidden in Purple Dusk, where it read as a smudge.

### Named Rules
**The Float Earns Shadow Rule.** A surface gets a drop shadow only when it floats above the page or is responding to hover. Resting panels get the inner highlight and nothing more.

## Shapes

Restrained, scale-driven corners: kbd and tags 3px, badges 4px, controls (buttons, inputs, menu items, avatars) 6px, cards, panels and alerts 10px, hero panels 14px, and only status pills fully round. Borders are 1px low-alpha rules; kbd keys carry a 2px bottom edge. The landing page uses the larger end of the same scale: 10px on its 44px buttons, 14px on screenshot frames and hairline grids, 8px on the screenshot inside a frame, and 20px on the closing panel.

## Components

### Buttons
Compact and tactile: a pressed-in fill with a 1px light top edge.
- **Shape:** gently squared (6px), 38px minimum height, 8px by 14px padding, 13px DM Sans 600.
- **Primary:** ember fill with white text and a 22% dark stroke; hover darkens to the hover fill, active to the active fill with an inset press shadow.
- **Hover / Focus:** 120ms quart-out colour transitions; active nudges down 1px. Primary focus is a 2px ground gap then a 2px ember ring; accent uses a blue ring.
- **Secondary:** tertiary graphite with a strong hairline and the surface highlight; hover lifts to the hover fill and hover stroke.
- **Accent / Danger / Warning / Ghost:** blue fill for informational actions, error fill for destructive, a 12% warning tint for caution, and a bare ash-text ghost that gains a hover fill.
- **Sizes:** small 30px at 12px text, large 44px at 15px, icon-only square, block full width.

### Chips (Badges)
- **Style:** 11px uppercase DM Sans 600 at +0.04em, tabular, 3px by 8px, 4px radius, 1px stroke.
- **State:** soft by default (12% fill tint, 32% ink stroke, ink text) in orange, blue, purple, success, warning, error, info and gray; `badge-solid` uses the fill with white text (dark text on warning); `badge-outline`, `badge-subtle`, `badge-pill` and sizes vary it.

### Cards / Containers
- **Corner Style:** 10px.
- **Background:** graphite raised; elevated cards use graphite tertiary.
- **Shadow Strategy:** surface highlight at rest; interactive cards lift 1px with the medium shadow and a hover stroke.
- **Border:** 1px hairline; header and footer divided by the soft hairline, footer on a 45% ground tint.
- **Internal Padding:** 20px body, 14px by 20px header.

### Inputs / Fields
- **Style:** inset well (graphite inset), strong hairline, 6px radius, 38px tall, 14px text, a faint inner top shadow.
- **Focus:** border turns signal blue with a 3px blue-muted ring.
- **Error / Disabled:** error border and ring in the error ink; disabled dims; readonly sits on graphite raised.

### Navigation
- **Sidebar links:** 13px DM Sans 500 in ash, 6px radius; hover takes a 4.5% white wash and bone text; active takes a 7.5% wash with a 2px inset ember rule on the left edge.
- **Top bar:** 56px, starts at the rail; theme toggle and user menu on the right.
- **Mobile:** the rail becomes a drawer with the extra-large shadow.

### Landing surface
The landing page composes its own small set of `lp-` classes from the system tokens. They are scoped to that page (inline in `Landing.cshtml`) and are the pattern for any future public marketing surface.

- **Landing buttons:** larger than portal buttons: 44px tall, 20px horizontal padding, 10px radius, 15px 600 text. Primary is the ember fill; secondary is a 60% raised-graphite wash with a hairline that firms to the hover stroke. A 36px small size serves the header. Focus is a 2px focus-colour outline at 3px offset; active nudges down 1px. The primary is labelled plain "Sign in".
- **Screenshot frame:** a 14px raised window with a hairline, 6px padding and the landing frame shadow; the screenshot inside rounds to 8px. Below 640px the image crops to a square from 40% across, past the sidebar.
- **Theme-matched screenshots:** each frame carries a dark and a light capture; `[data-theme]` shows the matching one. The one for the resolved theme loads eagerly with high fetch priority; the other is lazy, and after load the inactive panels prefetch for the theme on screen.
- **Feature tabs:** a vertical tablist. A tab is 18px by 20px with a 12px radius; at rest the title is ash, hover adds a 70% raised wash, selected takes the raised fill and a hairline and reveals its title, body and command chips. Arrow keys, Home and End move between tabs.
- **Command chips:** JetBrains Mono 12px slash commands in ember ink on ember muted, 6px radius.
- **Hairline grids:** a grid with a 1px gap over a hairline background inside a 14px hairline border, cells filled with the ground at 24px padding, so the gaps draw the rules. Cell heads are 15px 600 bone, text 14px ash; in the stack grid the second line is 12px mono in smoke.
- **Closing panel:** raised graphite, hairline, 20px radius, centred heading and the same two actions.
- **Motion:** only under `prefers-reduced-motion: no-preference`. The hero text fades up 8px over 700ms; the hero frame rises 28px from 98.5% scale and 6px blur over 900ms after 120ms; a newly selected panel fades in over 420ms; all on the expo-out curve. Smooth scrolling is enabled under the same query. With reduced motion everything is simply present.

## Do's and Don'ts

### Do:
- **Do** reserve ember for selected, active or primary, and put white text only on the `-fill` tokens.
- **Do** use the RGB-triplet tokens through Tailwind (`bg-bg-secondary`, `border-border-primary`, `bg-success/10`) so a page follows the active theme without edits.
- **Do** draw structure with 1px low-alpha hairlines and the inner highlight; save drop shadows for floating layers.
- **Do** set IDs, versions, counts, latency and slash commands in JetBrains Mono with tabular numerals.
- **Do** keep controls at 6px, panels at 10px and hero panels at 14px; only status pills go fully round.
- **Do** gate entrance motion behind `prefers-reduced-motion: no-preference` and use the quart-out and expo-out curves.
- **Do** ship every public screenshot in both themes and choose it by `data-theme`; captures come from the running portal with demo data.
- **Do** underline links inside sentences; standalone links stay bare.

### Don't:
- **Don't** use blue for selection or ember for links; the roles do not trade.
- **Don't** put white text on an ink token or text in a fill token.
- **Don't** add a drop shadow to a resting panel.
- **Don't** add the ember glow in Purple Dusk; it is hidden there by design.
- **Don't** load fonts from a third-party CDN; the faces are self-hosted.
- **Don't** emit animation that runs regardless of reduced motion, or use `transition: all`.
