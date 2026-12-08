# Techfos Jira — project & issue tracker

A Jira-style work tracker for teams: projects, boards, sprints, epics, issues, comments and reports. An independent project of its own.

## Go live
See **[DEPLOY.md](DEPLOY.md)** — Firebase sign-in, shared database, security rules, hosting on your own domain, backups and costs.

## Open it
| Where | How | Accounts |
|---|---|---|
| claude.ai artifact | open the shared link | everyone signs in with their Claude account; the page owner becomes admin, others ask to join or are added by an admin |
| Desktop / laptop | double-click `index.html` | first screen creates the workspace and the admin account (email + password); others create an account and wait for approval. "Explore with sample data" loads a demo (`admin@demo.local` / `demo123`) |

## Features
- **Your work** – assigned to me, worked on, recently viewed, starred projects, notifications (assignments, @mentions, comments, status changes).
- **Projects** – Scrum or Kanban, project key (e.g. `WEB-12`), lead, star, progress; create / edit / delete.
- **Board** – drag cards between columns, swimlanes by assignee or epic, quick filters (people, only mine, recently updated), sprint progress, complete sprint.
- **Backlog** – sprints and backlog, move issues between sprints, inline "type and press Enter" creation, epic filter, start / complete sprint (unfinished work moves on).
- **Timeline** – epics as bars from start to due date, progress, today line.
- **List** – sortable, searchable issue table.
- **Reports** – sprint burndown, velocity, created vs resolved, workload.
- **Project settings** – rename, change lead / type, add / rename / reorder / delete board columns and set their category.
- **Issues** – Epic, Story, Task, Bug, Sub-task; editable summary and description, status, assignee, priority, epic, sprint, story points, labels, due / start dates, flag, sub-tasks, linked issues (blocks / is blocked by / relates / duplicates), web links, time tracking with work log, comments with @mentions, full history, watch, clone, copy link, delete.
- **Filters** – search language such as `project:WEB assignee:me status:open`, quick filters, saved filters, CSV export.
- **Dashboards** – open / in progress / overdue / resolved, created vs resolved, status donut, open issues by project, workload, activity stream.
- **People** – roles (Admin, Member, Viewer), join requests, add people, edit, remove (their open issues become unassigned).
- Keyboard: `C` create, `/` search, `G` then `B` board, `?` shortcuts, `Esc` close. Deep links like `#issue-WEB-5`. Light and dark theme. Works on phones.


## Built for daily use
- **Ctrl/⌘ K command palette** — jump to any issue (type `WEB-12`), project or page, run actions, or create a task in one line.
- **Quick-add syntax** (palette and backlog): `Fix login @rahul !high #ui due:fri ~3 every:week` → assignee, priority (`!` high, `!!` highest, `!low`), labels, due date (`today`, `tomorrow`, `mon`…`sun`, `+3d`, `+2w`, `2026-12-20`, `20/12`), story points, repeat. Start with `bug:` or `story:` to set the type.
- **Keyboard first** — with an issue open: `A` assign to me, `M` comment (`Ctrl+Enter` sends), `E` edit description, `1–9` move to column, `F` flag, `T` start/stop timer, `J`/`K` next/previous issue. `Ctrl+Z` undoes the last move, bulk change or delete.
- **Undo** — every drag, delete and bulk change shows an Undo button for 8 seconds.
- **Bulk edit** — tick issues in List or Filters to change status, assignee, priority, sprint or labels together, or delete them.
- **Timer** — start a timer on an issue; stopping it logs the time in the work log. The running timer stays visible in the top bar.
- **Repeating issues** — set Repeat (daily, weekdays, weekly, monthly); when one is done the next is created with the next due date.
- **My stand-up** — "Your work" shows what you finished since the last working day, what is on today and your blockers; one click copies it for WhatsApp/Slack.
- **Markdown** in descriptions and comments — bold, italic, code, lists, headings, quotes, links, and `- [ ]` checklists you can tick right in the description. Writing an issue key like `WEB-12` links it.
- **@mention suggestions** while typing, **drafts** that survive a reload, **WIP limits** per board column, and the app reopens where you left off.

## Notes
- Desktop passwords are hashed but stored in this browser — fine for a shared office PC, not server-grade security.
- In the shared online version, roles are enforced by the app; anyone the page is shared with can technically change data.

## Development
Edit `src/techfos-jira.html`, then run `./build.sh` to regenerate `index.html` (desktop) and `public/index.html` (website). Security rules live in `firestore.rules`; tests in `tests/`.

Techfos Jira is an internal tool and is not affiliated with Atlassian.
