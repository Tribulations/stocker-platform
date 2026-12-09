# Stocker Platform

Stocker is a personal trading platform. It collects stock market data, stores it in PostgreSQL, serves it
through a REST API, and lets you scan, chart, backtest and journal trades from an Android app and a desktop
web panel.

This repository is the **umbrella** for the platform. It holds the cross-cutting docs (status, architecture,
ideas, guidelines) and platform scripts. Each component lives in **its own repository**, cloned side by side
in this folder and ignored by this repo's git (see [.gitignore](.gitignore)).

## Repositories

| Component | Repository | Stack | What it does |
|---|---|---|---|
| Data collector | [stocker-data-collector](https://github.com/Tribulations/stocker-data-collector) | Java, Maven, Flyway | Fetches OHLCV candlestick data (Yahoo Finance, FinanceBird, EODHD) and stores it in PostgreSQL |
| REST API | [stocker-rest-api](https://github.com/Tribulations/stocker-rest-api) | Java, Spring Boot | Serves the stored data: candlesticks, indicators, filters/scans, backtesting |
| Android app | [StockerAndroid](https://github.com/Tribulations/StockerAndroid) | Kotlin | Charts, combined filters, watchlists, alerts, backtesting, trade logs |
| Trade panel | [stocker-trade-panel](https://github.com/Tribulations/stocker-trade-panel) | React, TypeScript, Vite | Desktop web companion to the Android app, same backend |
| Platform (this repo) | [stocker-platform](https://github.com/Tribulations/stocker-platform) | Markdown, scripts | Platform docs and tooling |

## Getting started

```sh
git clone git@github.com:Tribulations/stocker-platform.git
cd stocker-platform
./scripts/clone-all.sh   # clones every component repo into this folder
```

Then follow each component's own README to build and run it.

## Docs

| File | Purpose |
|---|---|
| [AGENTS.md](AGENTS.md) | Onboarding and reading order for AI agents (and humans) |
| [STATUS.md](STATUS.md) | What's being worked on, what's done and tested, what's next |
| [ARCHITECTURE.md](ARCHITECTURE.md) | How the components fit together (decided design) |
| [GUIDELINES.md](GUIDELINES.md) | Rules every change follows |
| [BRAINSTORMING.md](BRAINSTORMING.md) | Ideas and open questions, **not decided** |
| [CHANGELOG.md](CHANGELOG.md) | Platform-level history |
| [docs/overview/](docs/overview/) | Early notes on the platform repo structure |

## Features

| Feature | Data collector | REST API | Android | Trade panel |
|---|---|---|---|---|
| Daily candlesticks | ✅ | ✅ | ✅ | ✅ |
| Intraday candlesticks | ✅ | ✅ | ? | ? |
| Charts with RSI / MACD | | ✅ | ✅ | ✅ |
| Combined filters (scans) | | ✅ | ✅ | ✅ |
| Watchlists | | | ✅ | ✅ (localStorage) |
| Backtesting | | ✅ | ✅ | ✅ |
| Trade logs (journal) | | | ✅ | ✅ (IndexedDB) |
| Scheduled alerts | | | ✅ | ❌ (out of scope for now) |

`?` = not yet checked. Keep this table up to date when a feature changes state.
