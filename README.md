# Agent standards

Shared guidelines for coding agents across every project in `~/dev`: default stack, security,
UI/UX and workflow. Claude Code loads them in every project via `~/.claude/CLAUDE.md`.

## Layout
- `STANDARDS.md`: the index of always-loaded rules; `install.sh` imports this one file
- `rules/`: short, always-loaded rules (keep the total under ~200 lines; `install.sh` warns)
- `skills/`: procedures loaded only when needed (`new-project`, `standards-check`, `add-auth`)
- `templates/`: a project's `AGENTS.md` (the real content) and `CLAUDE.md` (just `@AGENTS.md`)
- `DECISIONS.md`: the survey these defaults came from, and choices still open
- `install.sh`: wires it all into `~/.claude` (safe to re-run)

## Setup
    cd ~/dev/agent-standards && git init && ./install.sh

## Project files: AGENTS.md first
Each project keeps its instructions in `AGENTS.md`, which most coding agents read. Its
`CLAUDE.md` contains only `@AGENTS.md`, so Claude Code reads the same file. Edit `AGENTS.md`.

## Other agents
The `@` imports in `STANDARDS.md` only work in Claude Code. For another tool, point its global
instructions at the files in `rules/` (or paste them in), and keep skills Claude-only.

## How to change a rule
Edit it here, never in a project. When you correct an agent the same way twice, add a line here.
Keep rules terse and specific; give the reason for any rule that isn't obvious. Procedures go in
a skill, not a rule. Project-specific facts and exceptions go in that project's `AGENTS.md`.
A new rule file goes in `STANDARDS.md`; a new skill needs `./install.sh` re-run to link it.

## Rolling out to existing projects
In each project, run the `standards-check` skill ("check this project against my standards"),
then slim its agent file down to the template: project facts plus documented exceptions.
