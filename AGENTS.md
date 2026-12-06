# AGENTS.md

Guidance for AI coding agents (Claude Code, Codex, etc.) working in this repository.

## What this repository is

A collection of slide decks managed as code. There is **no repository-wide slide tool**. Each deck lives in its own directory under `decks/` and chooses its own tool (Marp, Slidev, reveal.js, ...).

## Hard rules

- Never install a slide tool, `package.json`, or tool config at the repository root. Everything a deck needs goes inside `decks/<deck-name>/`.
- Do not change one deck's files when working on another deck.
- Never commit `node_modules/`, `dist/`, `.env*`, or `.claude/settings.local.json`.
- Commit `package-lock.json` when you add or change dependencies.

## Deck conventions

- Directory name: `decks/<deck-name>/`, lowercase letters, digits, and hyphens only.
- Every deck has a `README.md` with its title, the tool it uses, and how to build and preview it.
- Node-based decks provide npm scripts:
  - `build` — writes the output to `dist/` (CI runs this).
  - `dev` — local preview (optional).
- Keep images and other assets inside the deck directory, for example `decks/<deck-name>/assets/`.

## Common commands

Run these from inside a deck directory:

```sh
npm ci          # install dependencies
npm run build   # build into dist/
npm run dev     # preview, if the deck defines it
```

## Environment

- Cloud sessions: `scripts/cloud-setup.sh` is the environment setup script (Japanese fonts for PDF export). `scripts/session-start.sh` runs as a SessionStart hook and installs each deck's npm dependencies. Project threads do not run repository hooks; run `bash scripts/session-start.sh` with `CLAUDE_CODE_REMOTE=true` by hand if dependencies are missing.
- CI: `.github/workflows/build-decks.yml` builds only the decks that changed.

## Language

The repository owner writes in Japanese. Deck content may be in Japanese or English; follow the language already used in the deck. Write commit messages in English.
