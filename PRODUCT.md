# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Users

- **Server admins and moderators** of the guilds this instance serves. They run the bot day to day from the admin portal: moderation, settings, members, audit logs, analytics.
- **Guild members.** They sign in with Discord to the member portal to play soundboard clips, send text to speech and trigger VOX announcements in voice channels, without admin rights.
- **Public visitors (non-members).** People who reach a deployed instance or the project without an account. The public landing page (`/landing`) is for them: a welcome and an overview of what the bot does. (Confirmed.)
- Secondary: developers who find the open-source repo and may self-host or fork it.

## Product Purpose

A single .NET process that runs a Discord bot and its web portal together. The bot handles slash commands, voice audio, moderation, reminders, scheduled messages and an LLM assistant; the portal lets admins manage every guild from a browser and lets members use the audio features from the web. Success is a guild that is easier to run and more fun to be in, managed without leaving the browser.

## Positioning

The bot and its admin portal are one product, not a bot plus a separate dashboard service: everything the bot does is visible and controllable from the web, live (SignalR). Voice-first community features (soundboard, Azure text to speech, Half-Life-style VOX clip announcements) sit next to serious moderation tooling. It is open source and self-hostable as a GHCR Docker image.

## Operating Context

- Lives inside Discord: slash commands, voice channels, @-mentions of the bot for the assistant.
- Web portal: admin side (role-gated: SuperAdmin, Admin, Moderator, Viewer) and member portal (Discord OAuth).
- Sign-in is ASP.NET Identity plus Discord OAuth. Anonymous visitors to `/` are redirected to `/landing`.
- Deployed by the owner for their own guilds; others may run their own instance.

## Capabilities and Constraints

- Features (truthful list): moderation (warnings, kicks, bans, mutes, cases, notes, tags, watchlists, flagged-event review queue, auto-moderation), soundboard, text to speech, VOX, unified now-playing, reminders with natural-language times, scheduled messages, welcome messages and auto roles, Rat Watch (accountability with community voting and leaderboards), a virtual currency, feature requests, member directory, message logging with consent, audit logging, analytics, performance dashboard, AI assistant via OpenRouter with per-user consent and usage tracking, GDPR-style consent and data export/delete, global search.
- Stack: .NET 10, ASP.NET Core Razor Pages, Tailwind, plain JS modules, SignalR, EF Core on PostgreSQL, Serilog and OpenTelemetry, Discord.NET.
- The landing page is a Razor Page using `_LayoutLanding`; it must support the app's light and dark themes (theme toggle) and reduced motion.
- **Open decision:** the product has no distinct brand name; it is called "Discord Bot". Do not invent one.
- **Open decision:** there is no public "add to server" invite flow. Do not present one.

## Brand Commitments

- Voice for public-facing copy: **confident product** (confirmed). Present it as a serious, polished tool, while staying strictly truthful.
- Terminology: "guild" in code and URLs; public copy may say "server" since that is the word visitors know.
- Existing assets: `wwwroot/images/logo.svg`, dashboard screenshots in light and dark (`wwwroot/images/landing/dashboard-{light,dark}.webp`).
- "Discord" is a third-party trademark: the page may name it, but must not imitate Discord's own branding as if it were Discord's product.

## Evidence on Hand

- Real product screenshots: `src/DiscordBot.Bot/wwwroot/images/landing/dashboard-light.webp`, `dashboard-dark.webp`.
- Public repository, issues and releases on GitHub (`cpike5/discordbot`); version from `ApplicationOptions.Version`.
- No testimonials, user counts, guild counts, uptime figures or press exist. Do not fabricate any.

## Product Principles

1. Truth over hype: every claim on a public surface maps to a feature that ships.
2. The bot and the portal are one thing; show them together.
3. Fun and control coexist: voice toys and moderation are equally first-class.
4. Members' data is theirs: consent is explicit, export and deletion are real.

## Accessibility & Inclusion

Both colour themes must hold contrast; honour `prefers-reduced-motion`; keyboard and skip-link support as on existing pages.
