# Brainstorming

Ideas, research and open questions for the platform. **Nothing here is decided** unless it has been moved into
[ARCHITECTURE.md](ARCHITECTURE.md). Don't implement from here without the user agreeing.

## Open questions

- **Alerts in the trade panel:** check when the panel is opened, or move alert scheduling to the server so both
  clients share it? (Noted in the trade panel README as needing its own design pass.)
- **Shared watchlists and trade logs:** both clients store these locally. Should they move to the backend so the
  phone and the desktop see the same data?
- **Running the whole platform locally:** a root `docker-compose.yml` (PostgreSQL + collector + API) was sketched in
  [docs/overview/key_overview_files.txt](docs/overview/key_overview_files.txt). Worth adding?

## Idea log

Newest first, dated.

- **2026-12-09:** Set up this umbrella repo with noty-style docs, to keep platform-wide status and ideas in one place.
