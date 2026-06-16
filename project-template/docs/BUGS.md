# Bug Log

> **The owner's list.** Every bug reported by the project owner (and every bug an agent
> discovers) lives here. This file is append-mostly: agents ADD bugs and MOVE them between
> sections, but **agents NEVER delete a bug entry.** A bug is only removed by the **owner**,
> by hand, after they have personally seen and confirmed it is fixed.
>
> Read this together with AGENTS.md §4 rule 8.

## Rules for agents (read before touching this file)

1. **Log every reported bug here immediately**, before starting a fix. Give it the next free ID.
2. **Never delete or edit away a bug entry.** Not even a duplicate, not even one you "just fixed".
   If you think something is a duplicate or invalid, leave it and add a note — the owner decides.
3. When you fix a bug, **move it from `## Open` to `## Fixed — awaiting owner verification`**,
   fill in the fix details and the commit hash. Do not move it to a "done" state yourself.
4. The owner is the only one who removes entries — they do that after verifying the fix with
   their own eyes. If a bug reappears, the owner (or you, on their report) moves it back to `## Open`.
5. A bug fix is **not** "done" (per AGENTS.md §4 rule 5) just because code changed — it is parked
   in "awaiting owner verification" until the owner confirms.

## ID scheme

`BUG-001`, `BUG-002`, … never reused. Keep the counter monotonic — the highest number ever used
is the next-minus-one even if earlier bugs were removed.

---

## Open

<!--
Newest on top. One block per bug. Template:

### BUG-00X — <short title>
- **Reported:** YYYY-MM-DD by <owner | agent>
- **Severity:** <blocker | high | medium | low>
- **Where:** <feature / file / screen / route>
- **Repro:** <exact steps to reproduce>
- **Expected:** <what should happen>
- **Actual:** <what happens instead>
- **Notes:** <stack trace, screenshots link, suspicions>
-->

_No open bugs._

---

## Fixed — awaiting owner verification

<!--
Agents move bugs here after fixing. They stay here until the OWNER removes them.

### BUG-00X — <short title>
- (carry over all fields from Open, plus:)
- **Fixed:** YYYY-MM-DD by <agent>
- **Fix:** <what was changed and why>
- **Commit:** <hash / `fix: ...` message>
- **How to verify:** <exact steps the owner should run to confirm>
-->

_Nothing awaiting verification._

---

## Owner notes

<!-- The owner's private scratch space. Agents do not edit below this line. -->
