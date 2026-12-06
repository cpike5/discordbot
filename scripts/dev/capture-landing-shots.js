// Captures the landing-page screenshots from the running app (offline mode, seeded with
// scripts/dev/seed-landing-demo.sql). Offline mode has no Discord connection, so the
// connection indicators are switched to the state the same components show when connected
// (the uptime tile, which has no real figure offline, is removed),
// and member counts (which come from the live Discord cache) are filled from the seeded rows.
//
//   node scripts/dev/capture-landing-shots.js <out-dir> [name,name]   (sign-in: admin@example.com / Audit-Pass-123!)
//   then, for each PNG (captured at 2x):
//   ffmpeg -i <name>-<theme>.png -vf scale=2160:-1:flags=lanczos -c:v libwebp -quality 80 \
//          src/DiscordBot.Bot/wwwroot/images/landing/<name>-<theme>.webp
const { chromium } = require('playwright');
const base = 'http://localhost:5124', G = '123456789012345678';
const out = process.argv[2];
const only = process.argv[3];
const KEYS = { dark: 'discord-dark', light: 'purple-dusk' };
const SHOTS = [
  ['dashboard', '/'],
  ['flagged', `/Guilds/FlaggedEvents/${G}`],
  ['moderation', `/Guilds/Analytics/Moderation/${G}`],
  ['soundboard', `/Portal/Soundboard/${G}`],
  ['reminders', `/Guilds/Reminders/${G}`],
  ['commands', '/Commands'],
];
function stage() {
  const SERVERS = { 'Pixel Pirates': '50', 'Late Night Study Hall': '25', 'Friday Raid Night': '16' };
  const TEXT = { 'Bot offline': 'Bot online', 'Offline': 'Online', 'Disconnected': 'Connected',
                 'Bot offline: activity is from the log': 'Live activity from every server' };
  // Status banner (dashboard)
  const b = document.querySelector('[data-bot-status-banner]');
  if (b) {
    b.classList.remove('offline');
    b.querySelectorAll('[class*="error"]').forEach(e => e.setAttribute('class', e.getAttribute('class').replace(/error/g, 'success')));
    b.querySelector('[data-status-heading]').textContent = 'Bot is Online';
    b.querySelector('[data-status-text]').textContent = 'Connected';
    b.querySelector('[data-summary-text]').textContent = 'Connected to 3 servers with 91 total members';
    const icon = b.querySelector('[data-status-icon] path');
    if (icon) icon.setAttribute('d', 'M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z');
  }
  // Portal header badge, sidebar footer
  document.querySelectorAll('.status-badge.offline').forEach(e => { e.classList.remove('offline'); e.classList.add('online'); });
  document.querySelectorAll('[data-bot-led]').forEach(e => e.setAttribute('class', 'bot-status-led'));
  document.querySelectorAll('[data-bot-footer]').forEach(e => { e.dataset.botState = 'online'; e.dataset.offlineMode = 'false'; });
  document.querySelectorAll('[data-bot-footer-detail]').forEach(e => { e.textContent = e.textContent.replace('Offline mode · ', ''); });
  // Text nodes
  const w = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT);
  const nodes = []; while (w.nextNode()) nodes.push(w.currentNode);
  for (const n of nodes) {
    const t = n.nodeValue.trim();
    if (TEXT[t]) { n.nodeValue = n.nodeValue.replace(t, TEXT[t]); continue; }
    if (t !== '0' && t !== '0%') continue;
    let a = n.parentElement, srv = null, label = null;
    for (let i = 0; i < 7 && a; i++, a = a.parentElement) {
      const at = a.textContent.replace(/\s+/g, ' ').trim();
      if (!label && at.length < 60) { const m = at.match(/^(Members|Uptime \(24h\))/i); if (m) label = m[1].toLowerCase(); }
      const s = Object.keys(SERVERS).find(k => at.includes(k));
      if (s && at.length < 300) { srv = s; break; }
      if (at.length > 300) break;
    }
    if (srv) { if (/Members\s*$/.test((n.parentElement.previousSibling?.textContent || '') + (n.parentElement.parentElement?.textContent || '').split(t)[0])) n.nodeValue = n.nodeValue.replace(t, SERVERS[srv]); }
    else if (label === 'members' && t === '0') n.nodeValue = n.nodeValue.replace('0', '91');
  }
  // Flagged events: the names offline mode cannot resolve from Discord, in the seeded order
  const who = ['jules', 'mira', 'marlow', 'dune', 'kit', 'xan']; let wi = 0;
  for (const n of nodes) {
    if (n.nodeValue.trim() === 'Unknown user' && wi < who.length) n.nodeValue = n.nodeValue.replace('Unknown user', who[wi++]);
    else if (n.nodeValue.trim() === '#unknown-channel') n.nodeValue = n.nodeValue.replace('#unknown-channel', '#general');
  }
  // Uptime is measured live and offline mode has none to show, so the tile is left out of the shot
  // rather than given a number.
  const up = document.querySelector('[data-stat-uptime]');
  let upCard = up;
  while (upCard && upCard.parentElement && upCard.parentElement.children.length < 4) upCard = upCard.parentElement;
  if (upCard && upCard !== document.body) { const grid = upCard.parentElement; upCard.remove(); grid.style.gridTemplateColumns = 'repeat(3, minmax(0, 1fr))'; }
  const sel = document.querySelector('select');
  if (sel && /channel/i.test(sel.options[0]?.textContent || '')) sel.options[0].textContent = '🔊 Lounge';
}
(async () => {
  const b = await chromium.launch();
  const c0 = await b.newContext(); const p0 = await c0.newPage();
  await p0.goto(base + '/Account/Login');
  await p0.fill('input[type="email"], input[name="Input.Email"]', 'admin@example.com');
  await p0.fill('input[type="password"]', 'Audit-Pass-123!');
  await Promise.all([p0.waitForLoadState('domcontentloaded'), p0.click('form button[type="submit"]')]);
  const state = await c0.storageState(); await c0.close();
  for (const theme of ['dark', 'light']) {
    const ctx = await b.newContext({ viewport: { width: 1440, height: 900 }, deviceScaleFactor: 2, storageState: state, colorScheme: theme, reducedMotion: 'reduce' });
    await ctx.addInitScript(t => { try { localStorage.setItem('theme', t); } catch (e) {} }, KEYS[theme]);
    for (const [name, route] of SHOTS) {
      if (only && !only.split(',').includes(name)) continue;
      const p = await ctx.newPage();
      await p.goto(base + route, { waitUntil: 'networkidle' }).catch(() => {});
      await p.waitForTimeout(1500);
      await p.evaluate(stage);
      await p.waitForTimeout(200);
      await p.screenshot({ path: `${out}/${name}-${theme}.png` });
      await p.close();
    }
    await ctx.close();
  }
  await b.close();
})();
