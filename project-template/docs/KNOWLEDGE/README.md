# Knowledge Base — silent guides

Step-by-step guides written by agents during setup, for things the user may not know how
to do yet (store consoles, signing, billing dashboards, deploys, third-party configs).

## Rules for agents
1. **Write proactively, surface only on request.** When setup involves an external system
   the user must configure manually, write the guide here — but do NOT walk the user
   through it unprompted. When the user asks "how do I X", point to or use the guide.
2. Each guide: written for a first-timer, exact menu/button names, known gotchas,
   and a "you are done when..." verification line.
3. Date every guide at the top. External UIs change — when a guide is used and found
   stale, update it in the same session.
4. Naming: `<system>-<task>.md` (e.g. play-console-setup.md, stripe-webhooks.md).
