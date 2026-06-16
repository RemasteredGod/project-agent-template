# Architecture

> One page. Data flow, system boundaries, where things live. The Conflict Gate reads this to
> detect architecture/platform collisions — keep it current.

## System overview
<client (web + mobile)> -> <Supabase / backend> -> <db / external APIs>

## Monorepo layout
- `packages/` — **shared core**: types, API client, validation, domain/business logic.
  Platform-agnostic. This is the source of truth for logic both platforms consume.
- `apps/web` — Next.js. SSR / Server Components / web-only APIs live here, NOT in packages.
- `apps/mobile` — Expo / React Native. Native modules / mobile-only APIs live here.

## Platform compatibility (read before any cross-platform feature)
- Build order: <which platform first>. The other arrives later via `platform-porter`.
- Anything placed in `packages/` MUST run on both web and mobile. No DOM, no `window`, no
  node-only or RN-only assumptions in shared code.
- **Known incompatibility classes (flag as MAJOR conflicts):** SSR/Server-Component-only logic;
  native-module-only features (camera, secure enclave, background tasks); web-only browser APIs;
  navigation models (Next routing vs Expo Router). For each, record the agreed alternative below.

## Data flow
1. ...

## Key boundaries
- Auth: ...
- Payments / billing: ...
- AI calls: ...

## Conflicts & constraints (gate writes here)
- <date> — <conflict> → <resolution / alternative> (see DECISIONS.md)
