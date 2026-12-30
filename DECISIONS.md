# Decisions

## Survey (21 Dec 2026)
What the projects in `~/dev` used when these standards were first written.

| Area | What's in use | Default chosen |
| --- | --- | --- |
| Backend | Spring Boot 4 / Java 25 (folio, top-down-zombie), Spring Boot 4 / Java 21 (photo-gallery, formula-forecast), Spring Boot 3.5 / Maven (trackit), Express (weighless, weatherhub, homelab-landing), Fastify (budget), Next.js server (zeroed-out), FastAPI / Flask (reviewer, radio-alarm, picam, video-download) | Spring Boot 4 + Java 25 + Gradle for full apps; Fastify + `node:sqlite` for small ones |
| Database | Postgres + Flyway (all Spring apps), Postgres + Drizzle (zeroed-out), SQLite (budget, weighless, homelab-landing, radio-alarm) | Postgres 17 + Flyway; SQLite for tier 2 |
| Frontend | Vite + React (folio, trackit, budget, weatherhub, formula-forecast, mxvisual), Next.js (photo-gallery, zeroed-out), plain Vite + TS (penny-profiles, games) | Vite + React + TanStack Query; plain Vite + TS for tier 1 |
| Styling | Tailwind 4 (trackit, photo-gallery, zeroed-out), Tailwind 3 (weatherhub, formula-forecast), MUI (weatherhub), plain CSS (folio, penny-profiles, clicker) | Plain CSS + custom properties |
| State | TanStack Query (folio, trackit), Redux Toolkit (formula-forecast), Zustand (budget) | TanStack Query for server state |
| Auth | Spring Security session + SPA CSRF (folio, trackit), same model on Fastify (budget), signed HMAC cookie (photo-gallery admin, zeroed-out), PIN + scrypt (weighless), JWT (formula-forecast), bcrypt (mmo) | Folio/TrackIt model everywhere |
| Lint | oxlint + oxfmt (folio), ESLint (others) | oxlint + oxfmt |
| Agent docs | `CLAUDE.md` in 13 projects (47 to 339 lines), `AGENTS.md` in 2 | Short project `AGENTS.md` (`CLAUDE.md` imports it) + these global rules |

## Decided (22 Dec 2026)
- Styling: plain CSS with custom properties (`tokens.css`), no CSS framework. Projects on
  Tailwind or MUI document it as an exception.
- Python: allowed as a hardware tier for Raspberry Pi and device projects only (picam,
  radio-alarm, weatherhub/sensor): FastAPI + uv + pytest.
- Frameworks: the stack is a set of defaults, not mandates. An agent may recommend another
  framework (Next.js for public/SEO pages, say) with a reason; once agreed it's a project
  exception. Covers photo-gallery and zeroed-out.
- Commits: agents commit freely on feature branches; never on `main`, never push or touch PRs
  unless asked.
- Agent files: a project's instructions live in `AGENTS.md`; `CLAUDE.md` is just `@AGENTS.md`.
- Security: a short always-loaded floor (`rules/security.md`); the sign-in model moved to the
  `add-auth` skill so it loads only when needed.
- Tier 2 runs TypeScript with native Node type stripping, not `tsx`.

## Decided (30 Dec 2026)
- Every standard is a default except the three safety rules in `core.md` (live data, git
  pushes and PRs, secrets). Agents raise a better approach as a question and I decide.

## Open (decide, then update `rules/`)
1. JWT in formula-forecast: move to the session model when next touched?
2. A real starter template (`template/`) copied from folio, instead of the new-project skill
   copying plumbing from reference projects each time.
3. Python lint/format for the hardware tier (ruff is the usual choice).
4. Backups of `data/` volumes and Postgres: where they go and how to restore.
