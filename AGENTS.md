# AGENTS.md

Onboarding for AI coding agents (and humans) working on **Stocker**, a personal trading platform made of several
components, each in its own git repository.

## How this folder is laid out

This folder is the **stocker-platform** umbrella repo. The component repos are cloned inside it but are **separate
git repositories**, ignored by this repo's `.gitignore`:

```
stocker-platform/            ← this repo: platform docs + scripts
├── stocker-data-collector/  ← own repo
├── stocker-rest-api/        ← own repo
├── StockerAndroid/          ← own repo
└── stocker-trade-panel/     ← own repo
```

- Commit platform docs here; commit code in the component's repo. **Never** add a component folder to this repo
  and don't turn them into submodules.
- `data-collector-fetch-available-stock-eodhd/` is a **git worktree** of `stocker-data-collector` (branch
  `fetch-available-stock-eodhd`), not a separate clone. Treat it as part of the data collector. Worktrees store
  absolute paths: if this folder is moved or renamed, run `git -C stocker-data-collector worktree repair
  ../data-collector-fetch-available-stock-eodhd`. More worktrees can be added the same way
  (`git -C <repo> worktree add ../<repo>-<branch> <branch>`) and must be added to `.gitignore`.
- Each component has its own README (and may have its own AGENTS.md / CLAUDE.md) with build and test commands.
  Those are the source of truth for that component; these root docs describe the platform as a whole.

## Start here: reading order

1. **[README.md](README.md):** what the platform is, the repositories, and the feature table.
2. **[STATUS.md](STATUS.md):** what is being worked on right now, what is done, tested or untested, and what comes next.
3. **[GUIDELINES.md](GUIDELINES.md):** the rules every change must follow.
4. **[ARCHITECTURE.md](ARCHITECTURE.md):** how the components fit together (data flow, database, API contract).
5. **[BRAINSTORMING.md](BRAINSTORMING.md):** ideas and open questions. **Not decided.** Don't implement from here
   without the user agreeing.
6. **[CHANGELOG.md](CHANGELOG.md):** platform-level history.

## Keeping the docs up to date (required)

The docs are the project's memory. After any change:

| What happened | Update |
|---|---|
| Started, implemented or verified work | `STATUS.md` (move the item between sections; say *how* it was tested) |
| A change that spans components or is visible to the user | `CHANGELOG.md` here under `[Unreleased]` (component-only changes go in that repo's history) |
| A design decision was made or changed | `ARCHITECTURE.md` (and remove/mark it in `BRAINSTORMING.md`) |
| A new idea, research finding or open question | `BRAINSTORMING.md` (Idea log, dated, newest first) |
| A coding or workflow rule changed | `GUIDELINES.md` |
| A feature changed state | the feature table in `README.md` |
| An API endpoint was added or changed | the REST API's docs, and every client that uses it is listed in STATUS if not yet updated |

**When the user shares something informally** (an idea, a preference, a constraint), decide whether it belongs in
one of these docs, update it, and tell the user briefly what you changed.

## Working conventions

- **Agile.** The plan grows step by step. Note ideas and open questions; decide together when a feature needs it.
- **Small, focused commits** that build, in the repo the change belongs to. Docs updates go in the same commit as the
  change where possible; when a change lives in a component repo, update this repo's STATUS/CHANGELOG in a separate
  `docs:` commit here.
- **Conventional Commits**: `feat: …`, `fix: …`, `docs: …`, `build: …`. In this repo, use the component as scope
  when a doc is about one: `docs(rest-api): …`.
- **Secrets** (API keys for data providers, DB passwords) live in untracked `.env` / `local.properties` files.
  Never commit them, not even in tests.
- Before calling something "tested", run the tests and/or verify it for real, and record in STATUS.md *how*.

## Production

The REST API and data collector run on the user's home server. **Never deploy, restart or change anything on the
server without the user saying so.**
