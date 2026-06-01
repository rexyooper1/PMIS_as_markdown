# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this project is

This is a **Project Management Information System (PMIS) built entirely from markdown files**, managed by Claude Code instead of a traditional application or a Windows File Explorer folder structure. The premise (see `PLAN.md`): a repository of markdown files that Claude Code creates, updates, and monitors can replace the standard project folder structure currently copied for each engagement.

**One repository is instantiated per project.** There is no shared application code — Claude Code *is* the system. The "logic" lives in conventions and in Claude's maintenance of the files, not in a build/test pipeline. Treat the markdown files themselves as the data store and the product.

**This repo is the canonical seed.** It is not itself a project — it holds the standardized templates, structure, and conventions that get copied to instantiate each project repo. This is the successor to "copy a standard folder structure." There is no build, lint, or test tooling and no language runtime; do not invent any.

## Key files

- **`STRUCTURE.md`** — the authoritative spec: canonical layout, the two file conventions, ID scheme, linking rules, and the change-log + dashboard rules. **Read it before creating or editing project artifacts.**
- **`templates/`** — one blank template per artifact; the canonical forms copied per project.
- **`templates/dashboard.html`** — self-contained styled dashboard skeleton.
- **`example-project/`** — a small filled-in instance demonstrating the pattern end-to-end.
- **`scripts/new-project.sh`** — copies `templates/` into a target dir to scaffold a new project repo.
- **`PLAN.md`** — original concept note.

## Working conventions (see STRUCTURE.md for the full spec)

- **Two artifact shapes.** Log artifacts (risks, tasks, requirements, …) are one table file per category with file-level YAML frontmatter and one row per item. Document artifacts (project plan, status reports, meeting notes, closeout, intake indexes) are structured markdown with fixed sections.
- **Stable IDs are the join keys.** Every item has a `PREFIX-###` ID, never reused; cross-artifact links use the bare ID. The dashboard rolls data up via these IDs.
- **The change log is append-only.** Every create/update/delete of project data appends a row to `change-log.md`. This is the data audit trail — distinct from `decisions.md` (the *why*) and `change-requests.md` (scope/contract changes). Core requirement, not optional.
- **Markdown is the source of truth; `dashboard.html` is derived.** It is a summary rollup, not a restatement, and is regenerated from `dashboard.md` and the data files. Keep its structure/styles unchanged so every project looks consistent.
- **Keep per-project structure consistent.** New artifact types should be added to `templates/` and `STRUCTURE.md`, not improvised per project.

## Instantiating a project

```sh
./scripts/new-project.sh /path/to/new-project-repo
```

Then fill in `project-plan.md`'s frontmatter and start populating artifacts.
