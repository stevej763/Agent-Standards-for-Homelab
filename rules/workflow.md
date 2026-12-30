# Workflow

## Before building
- Read the project's `AGENTS.md` and README first. For anything bigger than a small fix, say the
  plan in a few lines (what changes, where) before writing code.
- Ask when a choice is expensive to undo (schema, auth, public API, deleting data); otherwise
  decide, and say what you decided.

## While building
- Git: one branch (and worktree, where the project has scripts for it) per piece of work, named
  `feature/`, `fix/` or `chore/` + kebab-case topic. Never work directly on `main`.
- On the branch, commit each coherent step without being asked, and keep every commit building.
  Subject: short, imperative, sentence case, no prefix or full stop; a body when the why isn't
  obvious. No `Co-Authored-By` or other agent attribution lines. Stage specific files, never
  `git add -A`. Never commit `.env`, build output or test results.
- Run only the tests you're touching while working; the full suite before calling it done.
- Tests never wait on real time: inject clocks, limiters and delays.
- Spring integration tests share one context via a base `IntegrationTest` class holding every
  mock, and one singleton Postgres container.

## Definition of done
- Build, type-check, lint and the full test suite pass.
- New behaviour has a test; UI changes have been looked at in screenshots.
- README and the project's `AGENTS.md` updated when how things work, or how to run them, changed.
- A short summary: what changed, anything not done, anything the user should check.
