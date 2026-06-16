# apps/web — Next.js

Web app. SSR, Server Components, and web-only browser APIs live here. Import shared logic from
`packages/` — never duplicate domain logic. Anything web-only that mobile will also need must be
re-expressed via `platform-porter` against the shared core, not copied.
