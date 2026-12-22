---
name: standards-check
description: Audit a project against Steve's global agent standards and list where it differs. Use when asked to check, audit or align a project with the standards, or before a big refactor.
---

# Standards check

Read-only unless asked to fix things.

1. Read `~/dev/agent-standards/STANDARDS.md` and every rule it lists, `DECISIONS.md` (open
   questions there aren't deviations), and the `add-auth` skill if the project has sign-in.
   Then read the project's `AGENTS.md` / `CLAUDE.md`, README, build files, Dockerfiles, compose
   files, nginx config and auth code.
2. For each rule file, list where the project differs, as a table:
   rule | what the project does | exception already documented? | suggested action
   (align / document as an exception / leave).
3. Flag anything risky first: secrets with defaults, routes without auth, live data used in
   tests, CORS, credentials in URLs, containers running as root.
4. Check the agent files: `AGENTS.md` follows `templates/project-AGENTS.md`, and `CLAUDE.md` is
   just `@AGENTS.md`. If the project has only a long `CLAUDE.md`, propose the slimmed `AGENTS.md`.
5. Note anything this project does better than the standards, so the standards can be updated
   in `~/dev/agent-standards` instead. If this is a reference project named in the standards,
   say whether it still matches them.
6. End with the three changes most worth making. Don't make them without a yes.
