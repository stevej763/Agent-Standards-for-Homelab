# UI and UX

Each app has its own look, but they all behave the same way and are built the same way.

## Structure
- Plain CSS, no CSS framework (no Tailwind, MUI or similar) unless the project documents an
  exception. Design tokens (colour, type, spacing, radius) are defined once in `tokens.css` as
  custom properties. Components use tokens, never raw values.
- One vocabulary file (`labels.ts`) for user-facing names of statuses and types, so a thing is
  called the same everywhere.
- Filter, sort and tab state lives in the URL so views are linkable and survive a reload.
- Mobile-first: everything works at 375px wide with touch targets of at least 44px.
- Before designing a new app or redoing one, write the direction in `docs/design.md` (purpose,
  mood, palette, type, signature element) and agree it before building.

## Style rules
- Plain words in sentence case. No all-caps eyebrow labels, no `·`-joined meta strings, no `→` on
  links, no emoji in UI.
- One accent colour, spent on the thing the app is for.
- Every text/background pair meets WCAG AA. Dark and light both work if both are offered.
- Empty, loading and error states are designed, not left blank. Errors say what to do next.
- Keyboard and screen readers are part of the floor: real form controls, visible focus,
  `aria-label`s on icon buttons and charts, a table alternative for charts,
  `prefers-reduced-motion` respected.
- Destructive actions confirm and say exactly what will be lost.

## Checking
- UI changes are checked by running the app and screenshotting the touched pages with
  Playwright (mobile and desktop width) and looking at them before saying done. Use the
  project's screenshot script if it has one; otherwise run Playwright in its official Docker
  image (`mcr.microsoft.com/playwright`) rather than assuming it's installed locally.
