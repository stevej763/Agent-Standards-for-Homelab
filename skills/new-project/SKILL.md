---
name: new-project
description: Start a new app in ~/dev the standard way. Use when asked to create, scaffold or start a new project, app, site, tool or game.
---

# New project

1. Ask (once, together) only what you can't infer: what the app is for, who uses it (just me /
   a few people / public), what data it keeps, and whether it needs a server.
2. Pick the tier from `~/dev/agent-standards/rules/stack.md`. Say which and why in one line. If a
   framework other than the default would clearly suit better, recommend it with the reason
   and wait for a yes before scaffolding.
3. Scaffold by copying the structure of the reference project for that tier rather than
   generating from scratch:
   - Tier 1: `~/dev/games/geo-td` (Vite + TS, nginx Dockerfile)
   - Tier 2: `~/dev/finance/budget` (Fastify + `node:sqlite`, sign-in)
   - Tier 3: `~/dev/finance/folio` (Spring Boot + Postgres + React, sign-in, worktree scripts)
   - Hardware: no reference project yet; follow the hardware tier in `stack.md`.
   Copy only the plumbing (build files, Dockerfile, compose, nginx, auth, api client, test setup,
   scripts), never domain code. Rename packages, ports, env vars and cookie names. If the
   reference differs from the current rules (say it still uses `tsx`), follow the rules.
4. Create: `README.md` (what it is, how to run, settings, "Judgment calls"), `.env.example`,
   `.gitignore`, `docs/design.md` (design direction, to agree before building UI), an
   `AGENTS.md` from `~/dev/agent-standards/templates/project-AGENTS.md`, and a `CLAUDE.md`
   containing only `@AGENTS.md`.
5. Check it builds and starts in Docker on a free port, and that sign-in works if it has one.
   Then stop it.
6. `git init`, commit the scaffold as the initial commit on `main` (the one commit that goes
   there directly), and create a `feature/` branch for the first piece of work. Don't push.
