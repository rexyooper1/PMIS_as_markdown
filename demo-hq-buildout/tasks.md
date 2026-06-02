---
artifact: tasks
project: HQBO-2026
updated: 2026-06-01
---
# Tasks

<!-- One row per task. ID = TASK-###. Status: todo | in-progress | blocked | done. % = percent complete (0-100). Depends on = comma-separated TASK-### IDs. Linked deliverable = DEL-###. -->

| ID | Title | Owner | Start | Due | Status | % | Depends on | Linked deliverable |
|----|-------|-------|-------|-----|--------|---|------------|--------------------|
| TASK-001 | Submit permit application | Sam Delgado | 2026-03-01 | 2026-03-10 | done | 100 | — | DEL-001 |
| TASK-002 | Demolition of existing build-out | Marco Ortiz | 2026-04-05 | 2026-04-20 | done | 100 | TASK-001 | DEL-002 |
| TASK-003 | Frame partitions and demising walls | Marco Ortiz | 2026-04-21 | 2026-05-20 | done | 100 | TASK-002 | DEL-002 |
| TASK-004 | Hang and finish drywall | Marco Ortiz | 2026-05-21 | 2026-06-12 | in-progress | 60 | TASK-003 | DEL-002 |
| TASK-005 | Order long-lead HVAC units | Marco Ortiz | 2026-04-01 | 2026-04-15 | done | 100 | — | DEL-003 |
| TASK-006 | MEP rough-in | Marco Ortiz | 2026-06-15 | 2026-07-08 | todo | 0 | TASK-004 | DEL-003 |
| TASK-007 | Upgrade electrical panel | Marco Ortiz | 2026-05-25 | 2026-05-30 | blocked | 10 | — | DEL-003 |
| TASK-008 | Procure conference AV gear | AV Subcontractor | 2026-05-15 | 2026-05-29 | in-progress | 40 | — | DEL-004 |
| TASK-009 | Schedule framing inspection | Sam Delgado | 2026-06-08 | 2026-06-18 | todo | 0 | TASK-004 | DEL-002 |
| TASK-010 | Final inspections & CO walkthrough | Sam Delgado | 2026-09-08 | 2026-09-15 | todo | 0 | TASK-006 | DEL-005 |
