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

## Git — Monorepo con submodules

`seed-app` es el repo umbrella. Cada subrepo mantiene su propio historial y su propio remote en GitHub.

| Subrepo | Remote | Branch |
|---|---|---|
| `seed-frontend/` | https://github.com/andybolano/seed-frontend.git | `main` |
| `seed-backend/` | https://github.com/andybolano/seed-backend.git | `main` |

### Clonar por primera vez
```bash
git clone --recurse-submodules https://github.com/andybolano/seed-app.git
```

### Si ya clonaste sin submodules
```bash
git submodule update --init --recursive
```

### Actualizar submodulos al último commit
```bash
git submodule update --remote
```

### Commitear cambios en un subrepo
```bash
# Trabajar dentro del subrepo normalmente
cd seed-frontend        # o seed-backend
git add . && git commit -m "..." && git push

# Luego actualizar el puntero en el repo raíz
cd ..
git add seed-frontend   # o seed-backend
git commit -m "chore: bump seed-frontend to latest"
git push
```

## Shared conventions

| Convention | Value |
|---|---|
| Feature naming | kebab-case, identical in both repos |
| API source of truth | Backend spec (`docs/feature-{slug}/spec.md`) |
| Git | Submodules — historiales independientes, un repo umbrella |
| Language | Spanish or English, follow the developer's lead |
