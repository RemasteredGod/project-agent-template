# AGENTS.md — Project Contract

> Every agent (Claude Code, Cursor, Codex, any tool) reads this file first.
> `CLAUDE.md` is a copy of this file — keep them identical (or symlink:
> `ln -sf AGENTS.md CLAUDE.md`). Do not duplicate content elsewhere.
>
> Layered rules: `.claude/rules/AGENT-RULES-AND-WORKFLOW.md` holds the detailed
> agent-orchestration / workflow / git rules. Language-specific rules override the
> general ones (specific beats general). This file is the top-level contract.

---

## 0. Startup checks (DO THESE FIRST, IN ORDER)

### 0a. Initialization check
If this project is **uninitialized** — the `<PROJECT_NAME>` sentinel below is still
present, OR `docs/spec/PRD.md` is empty/missing — the project has not been set up yet.
**Run the `/bootstrap` skill** (`.claude/skills/bootstrap/`). It is a guided interview
that settles specifications, platform, stack, architecture, and a security baseline
**before any code is written**. Do not write source code until bootstrap is approved.

### 0b. Recovery check
If `docs/WIP.md` is **non-empty**, the last session crashed or was interrupted.
Before doing ANYTHING else:
1. Run `git log --oneline -10`, `git status`, and `git diff`.
2. Compare actual changes against the plan in WIP.md.
3. Report: what was planned, what was completed, what is half-done.
4. Wait for user confirmation before continuing or rolling back.

---

## 1. Project

- Name: <PROJECT_NAME>
- Repo type: **monorepo** (one repo, web + mobile + shared core)
- Platforms in scope: <web | mobile | both> — **build order:** <which first>
- One-line description: <...>

## 2. Stack (exact versions — never guess)  — default unless changed at bootstrap

- Node: see `.nvmrc`
- Shared core: `packages/` (types, API client, validation, domain logic — platform-agnostic)
- Web: **Next.js** — `apps/web`
- Mobile: **Expo / React Native** — `apps/mobile`
- Backend: **Supabase**
- Android: targetSdkVersion pinned in app.json / gradle.properties — read it, don't assume

## 3. Commands

- dev (web): `<npm run dev>` · dev (mobile): `<npx expo start>`
- test: `<...>` · lint: `<...>` · typecheck: `<...>` · build: `<...>`

---

## 4. Hard rules

1. **Spec & plan before code.** No source edits until the feature has a spec and an
   approved plan. Fill `docs/WIP.md` and commit it (`plan: <task>`) before editing source.
2. **Checkpoint commits.** Commit after every logical unit, max ~20 min apart. Prefix `wip:`.
3. **Never write a package version from memory.** Run `npm view <pkg> version` first.
   For Expo, ALWAYS use `npx expo install <pkg>`, never `npm install`.
4. **Read `docs/FEATURES.md` before searching the codebase.** Grep only if the map can't answer.
5. **Definition of done** = code works + tests pass + `docs/FEATURES.md` updated + WIP.md
   moved to `docs/SESSIONS/YYYY-MM-DD.md` + WIP.md cleared + commit `done: <task>`.
   *A bug fix is NOT done — it moves to `docs/BUGS.md` → "Fixed — awaiting owner verification"
   and stays there until the owner removes it.*
6. New architectural decisions AND every resolved MAJOR conflict go in `docs/DECISIONS.md`.
7. `main` is always runnable. Work on branches: `feat/<x>`, `fix/<y>`.
8. **Bug log is owner-owned.** Log every reported/found bug in `docs/BUGS.md`. Never delete a
   bug entry — when fixed, MOVE it to "Fixed — awaiting owner verification". Only the owner removes it.
9. **Never auto-run API setup or SQL schema.** These are account-bound and security-sensitive.
   Whenever a task needs manual setup (DB schema, API keys, a third-party console), DO NOT
   execute it — write a step-by-step guide in `docs/KNOWLEDGE/` and flag the task "needs owner".
10. **Resource intake.** Any incoming UI/UX file or repo runs `/resource-intake` FIRST: classify
    (source-of-truth | reference | base-to-modify), preserve the original, document it, register it
    in `resources/RESOURCES.md`. Source-of-truth resources are binding (deviation = MAJOR).

---

## 5. The Conflict & Feasibility Gate

Runs during bootstrap and at the START of every feature, before planning continues.
It must answer, in writing, the **critical questions**:

- **Platform compatibility** — web / mobile / both? Will this work on mobile, and how well
  (native modules, offline, push, store policy, background limits)?
- **Architecture conflict** — does this collide with an existing feature or the chosen
  architecture in a hard-to-reverse way? (e.g. a Next.js SSR/Server-Component feature that
  can't share code with React Native.) If yes → what's the alternative?
- **Security boundary** — does it touch auth, billing, PII, secrets, or server-side authz?
- **Reversibility** — migrations, public API changes, sticky dependencies.

### Severity

- **MINOR** — local, reversible, no functional/logic change (a package issue, a version bump,
  a naming choice). → **Solve it and continue. Log a one-liner. Do not interrupt the owner.**
- **MAJOR** — changes functionality or logic, OR is architectural/cross-cutting, OR crosses a
  security boundary, OR is hard to reverse, OR deviates from a source-of-truth resource, OR
  contradicts a recorded decision. → **See autopilot.**

On any MAJOR conflict the responsible agent must (1) state the conflict plainly, (2) give ≥2
alternatives with tradeoffs, (3) give a recommendation, (4) follow the autopilot rule, (5)
record the outcome in `docs/DECISIONS.md` before any code.

---

## 6. Autopilot

A single switch controlling how MAJOR conflicts are handled. Default: **off**.
Flip per session by telling the agent "autopilot on/off".

- **autopilot: off** (default) — MINOR auto-resolved; MAJOR → **stop and ask the owner**
  (with alternatives + recommendation) before proceeding.
- **autopilot: on** — MINOR auto-resolved; MAJOR → the agent picks the best option itself,
  records the decision + alternatives + reasoning in `docs/DECISIONS.md`, and continues
  without stopping.

**Safety floor (applies even when autopilot is on):** destructive or security-critical actions
ALWAYS hard-stop and ask — data-dropping/irreversible migrations, committing secrets,
adopting license-incompatible code, deleting owner data. (Owner may waive in writing per task.)

**Manual-setup floor:** API setup and SQL schema are never auto-run regardless of autopilot (rule 9).

---

## 7. Orchestration — main is the pilot

The main session owns `docs/spec/plan.md` and `docs/WIP.md`, fires subagents, reads their
returned summaries, runs the gate, and decides next. Subagents are ephemeral: scoped job →
return summary → die. See `.claude/rules/AGENT-RULES-AND-WORKFLOW.md` for orchestration detail.

The autopilot loop:
1. Main fires **code-runner** → executes WIP/plan tasks **sequentially**, commits + pushes.
   (Honors rule 9: API/SQL → KNOWLEDGE guide, flagged "needs owner", not executed.)
2. code-runner finishes its batch and dies.
3. Main fires **code-reviewer** → reviews the update, **rates 1–10**, returns to main.
   Below 7 → main runs a fix pass before continuing.
4. MAJOR conflict surfaced → main fires **architect**; then the §6 autopilot rule applies.
5. Bugs → **bug-solver** (works the `docs/BUGS.md` queue). Build failures → **build-error-resolver**.
6. web↔mobile porting → **platform-porter** (may spawn its own fenced child subagents).

Agents live in `.claude/agents/`. Skills/commands live in `.claude/skills/`
(`/bootstrap`, `/feature`, `/conflict-gate`, `/resource-intake`, `/security-review`,
`/release`, `/guide`). Run **`/guide`** any time for help.

---

## 8. Commit prefixes

`plan:` `wip:` `feat:` `fix:` `done:` `docs:` `chore:` `refactor:` `test:` `perf:` `ci:`
