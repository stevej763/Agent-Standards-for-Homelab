# Default stack

These are defaults, not mandates. Pick the smallest tier that fits. If a different framework
would clearly suit the project better (say Next.js for public pages that need SEO), recommend it
with the reason before building, and once agreed record it as an exception in `AGENTS.md`.

## Tier 1: static or client-only app (tools, games, single page)
- Vite + TypeScript (strict), no framework unless the UI needs one; Three.js for 3D.
- Built in a `node` stage, served by `nginx:alpine`.

## Tier 2: small app with a server (one user, light data)
- Node (current LTS) + TypeScript, ESM, strict. Fastify for the API, `node:sqlite` for storage,
  files in a mounted `data/` volume. Node runs the `.ts` files directly (no `tsx` or build step
  for the server): set `erasableSyntaxOnly` in tsconfig, so no enums or namespaces.
- Server tests: `node:test`.
- UI: tier 3's frontend when it has real UI; plain TS when it doesn't.

## Tier 3: full app (multi-user, real data, integrations, emails, jobs)
- Backend: Spring Boot 4, Java 25, Gradle (Kotlin DSL). Packages by feature, not by layer.
  PostgreSQL 17 + Flyway (Flyway owns the schema; `ddl-auto: none`; never edit an applied
  migration). Single error shape `{error, message, details?}`.
- Frontend: Vite + React 19 + TypeScript + React Router + TanStack Query. One `api/client.ts`
  is the only place `fetch` is called; all server state goes through query hooks.

## Hardware tier: Raspberry Pi and device projects only
- Python (current stable) + FastAPI, managed with `uv`, tests with pytest.
- Not for ordinary web apps: those use tiers 1 to 3.

## Always
- One origin: nginx serves the UI and proxies `/api/`. No CORS anywhere. Only `web` publishes a
  host port.
- Docker Compose: `compose.yaml` is the production shape; `compose.override.yaml` (or
  `compose.dev.yaml`) adds local-only services like a dev Postgres. `.env.example` lists every
  setting; `.env` is gitignored.
- Containers: pinned image tags (never `latest`), run as a non-root user, a `healthcheck` on a
  `/api/health` route, `restart: unless-stopped`.
- Logs: structured, one line per event, to stdout. Never log secrets, tokens or personal data.
- Fonts and icons are self-hosted (bundled or `@fontsource`), never from a CDN.
- Lint/format: oxlint + oxfmt for TS. Tests: Vitest (+ React Testing Library + MSW) for the
  frontend, JUnit + Testcontainers for Spring, Playwright for e2e and screenshots.
- New dependencies need a reason; prefer the platform (`node:crypto`, `fetch`, `node:test`).
