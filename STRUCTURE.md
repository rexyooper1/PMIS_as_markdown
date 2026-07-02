# PMIS Standard Structure

This repo is the **canonical seed** for the markdown PMIS. To start a project, copy the contents
of `templates/` into a fresh project repo (see [Instantiating a project](#instantiating-a-project)).
Every project repo follows the layout and conventions below so they all stay consistent.

## Two file conventions

**A. Log artifacts — one table file per category.**
File-level YAML frontmatter, then a single markdown table. Each row is one item with a stable ID;
per-item structured data lives in the table columns. An HTML comment under the heading documents the
allowed values for that file's enum columns.

**B. Document artifacts — structured markdown.**
YAML frontmatter plus fixed narrative sections. Used where prose matters (plan, status reports,
meeting notes, closeout, intake index sheets).

All files carry frontmatter with at least `artifact`, `project`, and `updated`.

## Canonical layout

| File / folder | Conv. | Purpose |
|---------------|-------|---------|
| `project-plan.md` | B | Charter: objectives, scope, approach, governance. Frontmatter holds project/contract/PoP/budget. |
| `dashboard.md` | B | Rollup, source of truth for the dashboard. |
| `dashboard.html` | — | Generated from `dashboard.md` + data files. Regenerate on change. |
| `kanban.html` | — | Generated from `tasks.md`; view-only board grouped by task status. Regenerate on change. |
| `change-log.md` | A | Append-only data audit trail. |
| `requirements.md` | A | REQ — what must be delivered. |
| `deliverables.md` | A | DEL — what gets produced/handed over. |
| `risks.md` | A | RISK — potential problems. |
| `issues.md` | A | ISS — realized problems. |
| `tasks.md` | A | TASK — work items. |
| `milestones.md` | A | MS — schedule milestones with baseline/forecast/actual. |
| `decisions.md` | A | DEC — choices + rationale (the "why"). |
| `change-requests.md` | A | CR — scope/schedule/cost/contract changes + approval. |
| `acceptance.md` | A | ACC — deliverable sign-offs. |
| `stakeholders.md` | A | STK — people/contacts. |
| `assumptions.md` | A | ASM — assumptions (RAID). |
| `dependencies.md` | A | DEP — dependencies (RAID). |
| `budget.md` | A | COST — budget vs. committed/actual/forecast + totals. |
| `closeout.md` | B | Final acceptance + lessons learned + archive checklist. |
| `reports/status-YYYY-MM-DD.md` | B | One status report per reporting period. |
| `meetings/YYYY-MM-DD.md` | B | Meeting notes; decisions → decisions.md, actions → tasks.md. |
| `solicitation/index.md` | B | RFQ/RFP index + source files. |
| `contracts/index.md` | B | Contract copies (reviewed/signed) + modifications index. |
| `po/index.md` | B | Purchase order index. |
| `proposal/index.md` | B | Proposal index. |
| `imported/index.md` | B | Raw imported data + provenance. |

## ID scheme

`PREFIX-###` — zero-padded, sequential, **never reused** (deleting a row doesn't free its ID).

| Prefix | Artifact | Prefix | Artifact |
|--------|----------|--------|----------|
| `REQ`  | requirements | `ACC` | acceptance |
| `DEL`  | deliverables | `STK` | stakeholders |
| `RISK` | risks | `ASM` | assumptions |
| `ISS`  | issues | `DEP` | dependencies |
| `TASK` | tasks | `COST`| budget lines |
| `MS`   | milestones | `DEC` | decisions |
| `CR`   | change requests | | |

**Linking:** reference items by bare ID in the relevant column (e.g. a deliverable row lists
`REQ-002, REQ-005`; an issue links its originating `RISK-007`). These IDs are the join keys the
dashboard uses to roll data up.

## The change-log rule (core)

`change-log.md` is **append-only**, newest row at the bottom. **Every** create / update / delete of
project data appends a row: `Timestamp | Artifact | Item ID | Field | Old → New | Changed by | Note`.
This is the data audit trail and is distinct from:
- `decisions.md` — the *why* behind a choice.
- `change-requests.md` — *scope/contract* changes and their approval.

## The dashboard rule

`dashboard.md` is the human-maintained rollup (counts, top risks/issues, budget totals, milestone
status, overdue tasks). It is a **summary, not a restatement** of the data files.

`dashboard.html` is regenerated from `dashboard.md` and the underlying data whenever they change. It
is self-contained (inline CSS, no server, no external assets) so it opens directly in a browser and
looks identical across every project. Fill the `{{...}}` placeholders and the rows inside each
`<!-- DATA: ... -->` region; **do not** change its structure or styles — that's what keeps projects
consistent.

`kanban.html` follows the same rule: it is a self-contained, view-only board regenerated from its
source (`tasks.md`) whenever tasks change, with cards grouped into the `todo | in-progress | blocked |
done` columns. `tasks.md` stays the source of truth — the board is derived, never edited directly —
and its structure/styles must stay unchanged across projects. Regenerating a derived view
(`dashboard.html` or `kanban.html`) is not itself a project-data change, so it appends no
`change-log.md` row.

## Instantiating a project

Copy the template set into a new repo and fill in `project-plan.md`'s frontmatter:

```sh
./scripts/new-project.sh /path/to/new-project-repo
```

Or by hand: copy everything under `templates/` to the new repo root, rename
`reports/status-YYYY-MM-DD.md` and `meetings/YYYY-MM-DD.md` to real dates as needed, and replace the
`<placeholder>` frontmatter values.

See `example-project/` for a small filled-in instance.
