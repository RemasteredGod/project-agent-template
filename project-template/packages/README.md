# packages/ — shared core

Platform-agnostic code consumed by BOTH `apps/web` and `apps/mobile`: types, API client,
validation, domain/business logic. This is the source of truth for logic.

HARD CONSTRAINT: no DOM, no `window`, no Next.js-only or React-Native-only or node-only
assumptions. If it can't run on both platforms, it does not belong here — it belongs in `apps/*`.

Suggested: `packages/core` (domain), `packages/api` (client + types), `packages/validation`.
