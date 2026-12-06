---
version: 1
slug: "src-discordbot-bot-pages-landing-cshtml"
primary_target: "src/DiscordBot.Bot/Pages/Landing.cshtml"
related_targets: []
---

# Landing page (/landing)

Scope: the public landing page for signed-out visitors. Mode: Persuade.

Audience: public visitors who are not members of this instance's servers; secondary, developers who find the project.
Job: welcome them and give a clear overview of what the bot does. Primary action: Sign in (Discord). Secondary: GitHub.
Proof: real screenshots of the running portal only (dashboard, member soundboard/TTS portal, moderation, analytics), captured from the app with seeded demo data, in light and dark. No invented counts, users or testimonials.
Sections (user-confirmed): hero, feature overview, built-with (tech stack), footer. The self-host and About sections are dropped; GitHub stays as a link.
Craft bar: Linear and Vercel (user-named).

## Direction contract

THESIS: The category standard, executed to Linear/Vercel precision: a centred headline, one clear Sign in action and the real portal as the hero image. It refuses retro costume, novelty metaphors and loud neon; the product's own interface is the spectacle.

OWN-WORLD: The portal's own system: Graphite surfaces (#0f1114 ground) with the Ember accent (#e6602b) in dark, the matching light theme; Bricolage Grotesque display set tight, DM Sans body, JetBrains Mono for slash commands and small labels. Hairline borders, 1px grid lines, restrained radial ember glow behind the hero shot only. No icon tiles, no coloured card soup.

STORY: Visitors read what it is in one line, see the real portal, then scan grouped features (moderation, voice, community, assistant, portal and privacy), each anchored by a real screenshot or a real slash command, then the stack it is built on; they sign in or open GitHub.

FIRST VIEWPORT: Slim nav (wordmark left; Features, Built with, GitHub; Sign in button right). Centred: a two-line Bricolage headline at about 72-80px, a one-sentence sub, Sign in (Ember, primary; labelled plain "Sign in" because the login page offers local accounts as well as Discord) beside View on GitHub (outline). Below, the dashboard screenshot at about 1100px wide begins inside the fold, framed in a hairline window with an ember glow under it in dark (none in light, where it read as a smudge).

FORM: canon (the standing exit, chosen by the user after one rejected hand and one safer re-roll); seed: seed:ce519ce83b795f04. Signature interaction: the hero screenshot rises and sharpens into place on load, and feature rows swap their screenshot as you move through them (tab/hover-select), both honouring reduced motion.

FINISH: unreviewed and undocumented is unfinished; this build ends with the finish review, the verdict, DESIGN.md, and every shipping raster carrying its provenance
