# Security (production)

> Security is a hard gate, not a checklist afterthought. `/security-review` is MANDATORY on any
> change touching auth, billing, PII, secrets, server-side authorization, or data. CRITICAL/HIGH
> findings block commits. Security-boundary conflicts are always MAJOR and never auto-waived by
> autopilot (safety floor).

## Trust boundaries
- Client (web + mobile) is untrusted. All authorization is enforced **server-side**.
- <list each boundary: client ↔ Supabase, Supabase ↔ external APIs, etc.>

## Secrets
- Never commit secrets. `.env` is gitignored; keep `.env.example` current.
- API keys and service credentials are set up MANUALLY (AGENTS.md §9) — see `docs/KNOWLEDGE/`.

## AuthN / AuthZ
- Auth model: <...>. Every protected route/RPC checks identity AND authorization server-side.
- Supabase **Row Level Security** policies required on every table holding user/PII data.

## Data & privacy
- PII handled: <...>. No PII in logs. Least-privilege queries (no over-broad selects).

## Dependencies & licenses
- Audit new dependencies. Record licenses. GPL-or-similar into a proprietary product = MAJOR conflict.

## Mobile / web specifics
- Tokens in secure storage (Keychain/Keystore, not AsyncStorage plaintext). Validate deep links /
  intents. Set CORS/CSP on web. Pin or verify critical native dependencies.

## Cadence
- Dependency audit: <interval>. Threat-model review when boundaries change.
