# Architecture

The decided technical design of the Stocker platform as a whole. Component internals are documented in each
component's own repo; this file covers how they fit together. Ideas not yet decided belong in
[BRAINSTORMING.md](BRAINSTORMING.md).

## 1. Components and data flow

```
 Market data providers                    ┌──────────────────┐
 (Yahoo Finance, FinanceBird, EODHD) ───▶ │  data collector  │  Java, scheduled runs
                                          └────────┬─────────┘
                                                   │ JDBC, Flyway migrations
                                                   ▼
                                          ┌──────────────────┐
                                          │    PostgreSQL    │  candlesticks (daily + intraday)
                                          └────────┬─────────┘
                                                   │
                                                   ▼
                                          ┌──────────────────┐
                                          │     REST API     │  Spring Boot, OpenAPI / Swagger
                                          │  indicators,     │
                                          │  filters,        │
                                          │  backtesting     │
                                          └───┬──────────┬───┘
                                    HTTPS /api│          │HTTPS /api
                                              ▼          ▼
                                   ┌──────────────┐  ┌──────────────┐
                                   │ Android app  │  │ Trade panel  │
                                   │ (Kotlin)     │  │ (React, web) │
                                   └──────────────┘  └──────────────┘
```

## 2. Responsibilities

| Component | Owns | Does not |
|---|---|---|
| Data collector | Fetching and parsing provider data, the database schema (Flyway migrations), writing candlesticks | Serve data to clients |
| REST API | Reading the database, indicators (RSI, MACD, …), scans/filters, backtesting engine | Write market data |
| Android app | Mobile UI, local watchlists and trade logs, scheduled alerts (WorkManager) | Compute indicators or backtests itself |
| Trade panel | Desktop UI, local watchlists (localStorage) and trade logs (IndexedDB) | Scheduled alerts (no browser equivalent yet) |

## 3. Contracts between components

- **Database schema:** owned by the data collector's Flyway migrations. The REST API reads it; a schema change
  means checking the API in the same piece of work.
- **REST API:** documented by its OpenAPI spec (Swagger UI) and `stocker-rest-api/docs/`
  (`endpoint-definitions.md`, `backtesting.md`). Both clients depend on it; a breaking change means updating both
  clients, or versioning the endpoint.

## 4. Deployment

- The REST API and the data collector run on the user's home server (systemd services, deployed via each repo's
  `make deploy-snapshot`). The API is reachable over HTTPS under `/api` behind Apache.
- The trade panel proxies `/api/*` in development (see its `vite.config.ts`); a production build needs
  `VITE_API_BASE_URL` and CORS on the API.

## 5. To be documented

- Database tables and their meaning (daily vs. intraday).
- Which endpoints each client uses.
- How data collection is scheduled and which symbols/exchanges are collected.
