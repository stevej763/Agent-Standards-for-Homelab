# Steve's global standards: core

These rules apply to every project under `~/dev` unless the project's own `AGENTS.md` says
otherwise. A project exception must name the rule it replaces ("Instead of the default X, this
project uses Y because Z"). Source of truth: `~/dev/agent-standards` (edit there, not in a project).

## Context
- Personal, self-hosted apps, run in Docker on a home server and reached over the LAN. Usually
  single-user or a handful of users. Prefer simple and robust over scalable.
- Dev machine: macOS on Apple Silicon. Docker is the primary way to build and run anything. Don't
  assume a JDK, Maven or Gradle is installed locally.
- npm blocks install scripts on this machine: no npm packages that need a native build
  (use `node:sqlite`, not `better-sqlite3`).
- British English in UI text, docs and commit messages.

## Non-negotiables
1. Live data is read-only. The running Docker copy of an app, and any `data/` folder or database
   it uses, belongs to the user: read it if useful, never write to it. Test against a throwaway
   instance (own port, in-memory or temporary database), then stop it.
2. Commit freely on a feature branch. Never commit to `main`, push, or open or merge a PR unless
   asked in this conversation.
3. No secrets in git, logs, URLs, responses or error messages. Required secrets have no defaults:
   the app refuses to start and names what's missing.
4. No stubs or TODOs left behind. Anything added must work end to end, or not be added.
5. Prefer the simplest working implementation. When a requirement is ambiguous, pick something
   reasonable and record it in the README under "Judgment calls".
6. Reuse before writing: if another project of mine already solves this (auth, layout, emails,
   screenshots), follow that approach rather than inventing a new one.
7. Anything AI-generated is labelled "AI generated" wherever a user sees it.
