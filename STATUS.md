# Status

Tracks what is being worked on across the platform and how far each piece has come.
Update this file whenever work starts, finishes or is verified.

**Legend / workflow:** an item moves through
`Next up → Currently working on → Implemented, not yet tested → Done & tested`.
An item only counts as **tested** when it has been verified through automated tests, on a real device / live
service, or both. Record how it was tested. Prefix each item with the component: **[collector]**, **[api]**,
**[android]**, **[panel]** or **[platform]**.

_Last updated: 2026-12-09_

---

## 🚧 Currently working on

- **[platform]** Umbrella repo and platform docs set up (this file and its siblings).

## 🧪 Implemented, not yet tested

- **[panel]** Trade panel brought up to feature parity with the Android app (charts, combined filters, watchlists,
  backtesting, trade logs; commit `6041f1b`). How far it has been tested is not yet recorded.

## ✅ Done & tested

_Nothing recorded here yet. Add items as they are verified, with how they were tested._

## ⏭️ Next up

- **[platform]** Fill in ARCHITECTURE.md from the components (database schema, endpoints each client uses).
- **[platform]** Check the `?` cells in the README feature table.

## Component snapshot (2026-12-09)

| Component | Branch | Latest commit |
|---|---|---|
| stocker-data-collector | `main` | `bec3ef8` Bump minor version (after EODHD + intraday tables, PR #35) |
| stocker-data-collector (worktree) | `fetch-available-stock-eodhd` | `01873eb` |
| stocker-rest-api | `main` | `df17f7e` Bump minor version (after backtesting v8, PR #53) |
| StockerAndroid | `feature/backtesting-v7` | `6415d7e` Merge PR #60 |
| stocker-trade-panel | `main` | `6041f1b` Implement features already available in the android version |
