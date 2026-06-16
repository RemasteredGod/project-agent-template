# <PROJECT_NAME>

Production-grade monorepo template (web + mobile + shared core) with an agent-driven,
spec-first workflow. Security and architecture are first-class. Nothing gets coded until
the spec, the plan, and the conflicts are settled.

## First run

Clone, open Claude Code in the repo, and it will detect the project is uninitialized and
run the **`/bootstrap`** interview — a guided spec + plan discussion (platform, stack,
architecture, security baseline). Approve it, and the repo is ready to build.

> Bootstrap prompt (if it doesn't auto-trigger):
> "Read AGENTS.md, then run /bootstrap to initialize this project."

After init, every new session starts with:
> "Read AGENTS.md, docs/FEATURES.md, docs/WIP.md, docs/BUGS.md, docs/spec/plan.md, and the
> latest file in docs/SESSIONS/. Tell me the current state and any open bugs before doing anything."

## How it works

**Main is the pilot.** The main session plans, fires subagents, reads their summaries, runs
the Conflict Gate, and decides next. Subagents do one scoped job in isolation, then die.

**Lifecycle:** `/bootstrap` (once) → `/feature` per feature → research & reuse → spec →
**Conflict & Feasibility Gate** → plan → tasks → TDD → code-review + security-review → commit/PR
→ update docs. See `AGENTS.md` for the contract.

**The Conflict Gate** classifies every conflict. MINOR (package issue, reversible, no
logic change) → fixed automatically. MAJOR (changes functionality/logic, architecture,
security, irreversibility, or deviating from a source-of-truth resource) → handled per the
**autopilot** switch: off = ask you; on = decide + log to DECISIONS.md + continue. A safety
floor (destructive/security actions) always stops regardless.

**Manual setup is never auto-run.** API keys and SQL schema get written up as step-by-step
guides in `docs/KNOWLEDGE/` and flagged "needs owner" — never executed for you.

**Resources you bring in** (designs, repos) run `/resource-intake` first: you classify them
source-of-truth / reference / base-to-modify; the original is preserved; the agent understands
and documents the code; it's registered in `resources/RESOURCES.md`.

## The agents (`.claude/agents/`)

| Agent | Job |
|---|---|
| planner | Implementation planning |
| architect | System design; resolves MAJOR conflicts |
| security-reviewer | Mandatory on auth/billing/PII/server/data |
| code-reviewer | Reviews each update, rates **1–10**, reports to main |
| tdd-guide | RED → GREEN → refactor, 80%+ coverage |
| code-runner | Executes WIP/plan tasks sequentially + git; ephemeral; API/SQL carve-out |
| bug-solver | Works the `docs/BUGS.md` queue |
| platform-porter | Converts web↔mobile using shared-core logic; may nest subagents |
| build-error-resolver | Fixes build failures _(stub)_ |
| e2e-runner | Critical-flow E2E _(stub)_ |
| refactor-cleaner | Dead-code cleanup _(stub)_ |
| doc-updater | Keeps docs in sync _(stub)_ |

## The commands (`.claude/skills/`)

`/bootstrap` · `/feature` · `/conflict-gate` · `/resource-intake` · `/security-review` ·
`/release` · **`/guide`** (help — run any time).

## Layout

```
.claude/        agents, skills (commands), rules, settings.json (hooks)
docs/           spec/ (PRD, plan, per-feature), ARCHITECTURE, SECURITY, DECISIONS,
                FEATURES, WIP, BUGS, SESSIONS/, KNOWLEDGE/ (manual-setup guides)
packages/       shared core: types, api client, validation, domain logic
apps/web/       Next.js
apps/mobile/    Expo / React Native
resources/      design/ refs/ brand/ copy/ + RESOURCES.md (intake index)
scripts/        checkpoint.sh
```

Start here → `AGENTS.md` (the contract).
