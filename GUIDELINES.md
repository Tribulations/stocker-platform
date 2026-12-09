# Development Guidelines

Rules that apply across all Stocker components. A component may add its own rules in its repo; it shouldn't
contradict these. If a change has to break a rule, write down why in the commit message, and update this file if
the rule itself should change.

## 1. Core goals

1. **Correct data.** Trading decisions are made from this data: prefer failing loudly over storing or showing
   wrong or partial data silently.
2. **Clear boundaries.** Each component talks to the others only through its public contract (the database schema
   for collector → API, the REST API for API → clients). No client reaches into the database directly.
3. **Readable code** over clever code. Small functions and files, explicit error types.
4. **Simple and cheap.** Build the simplest thing that works and grow it step by step.

## 2. Cross-component changes

- Change the producer first, keep the old behaviour working until every consumer is updated, then remove it.
- Record in STATUS.md which components still need updating when a contract changes.
- Keep the Android app and the trade panel at the same behaviour for shared features (indicator settings,
  filter semantics, backtest parameters), unless a difference is decided and written down in ARCHITECTURE.md.

## 3. Secrets and private data

- API keys, DB passwords and server details live in untracked files (`.env`, `local.properties`). Commit only
  templates (`.env.template`, `.env.example`).
- Personal trade logs and watchlists are private data. Don't commit them or put real ones in tests.

## 4. Workflow

- Work on a branch in the component repo; merge through a pull request.
- Run that component's tests before pushing (see its README).
- Update the platform docs as described in [AGENTS.md](AGENTS.md).
