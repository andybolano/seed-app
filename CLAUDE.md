# CLAUDE.md — Seed App (Root)

This is the root of a dual-repo fullstack seed application.
The global orchestrator (`fullstack-orchestrator`) is the single entry point for all development.

---

## Structure

```
seed-app/
├── seed-frontend/    — React 18 + Vite + Clean Architecture
│   ├── .claude/      — front-orchestrator + 6 specialized agents + 9 skills
│   └── src/          — modules, ui-lib, core, shared
└── seed-backend/     — Laravel 11 REST API
    ├── .claude/      — jarvis + 14 specialized agents + 4 skills
    └── app/          — Controllers, Services, Models
```

## How to work

- **From this directory**: the `fullstack-orchestrator` handles routing automatically.
  - FRONTEND tasks → delegates to front-orchestrator protocol (seed-frontend/)
  - BACKEND tasks → delegates to jarvis protocol (seed-backend/)
  - FULLSTACK tasks → coordinates both in sequence with a shared featureName

- **From `seed-frontend/`**: `front-orchestrator` is the entry point (full TDD pipeline).
- **From `seed-backend/`**: `jarvis` is the entry point (spec → plan → execute → QA).

## Shared conventions

| Convention | Value |
|---|---|
| Feature naming | kebab-case, identical in both repos |
| API source of truth | Backend spec (`docs/feature-{slug}/spec.md`) |
| Git | Independent repos, independent histories |
| Language | Spanish or English, follow the developer's lead |
