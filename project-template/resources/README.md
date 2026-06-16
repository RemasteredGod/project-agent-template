# Resources

Single home for all non-code assets. Everything brought in goes through `/resource-intake`
(classify → preserve original → understand → document → register in `RESOURCES.md`).

- `design/` — source-of-truth design files (Figma/Stitch exports, mockups, wireframes)
- `refs/`   — reference-only material (inspiration, competitor refs, reference repos)
- `brand/`  — logo files, fonts, `palette.md` (single source of truth for colors)
- `copy/`   — store listings, landing copy, legal pages, email templates
- `RESOURCES.md` — the master index of every ingested resource
- `_UNDERSTANDING-TEMPLATE.md` — comprehension doc written per ingested code resource

Rules:
- Small files (<5 MB) commit directly. Heavy files: keep in cloud, drop a `LINK.md`.
- Never invent hex codes — reference `brand/palette.md`.
- Originals are preserved byte-for-byte; the only allowed change on import is fixing a genuine
  bug/error in the source, which must be documented in the understanding doc.
