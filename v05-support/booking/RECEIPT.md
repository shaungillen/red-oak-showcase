# Red Oak Studio — Booking Production 01

Date: 2026-11-30. Research authority: mem-20261130T214613Z-0f72eeed. Baseline: 6f7641d.

## Implementation
- Same application and API routes in standalone and embedded modes; `mode=modal` is a private native-dialog review shell. Explicit `mode=embedded` or automatic iframe detection removes the decorative field; explicit `mode=standalone` restores it.
- Nine JPEG backgrounds reuse the existing Refine 04/R treatment-image mappings; image variants are presentation assets only. Catalog-driven duration options, equal-width responsive row, optional eligible practitioner toggle, separate enhancement selection and accordion disclosure, updated appointment totals, full week month/year labels, accessible day labels and selected-state semantics, larger touch targets and visible focus; fixed modal close and focus restoration.
- Existing catalog, availability and reservation API handlers, shared-room logic and notification adapters untouched. No reservations submitted or messages sent.

## Private review URLs
- http://127.0.0.1:8768/?treatment=Deep+Tissue
- http://127.0.0.1:8768/?mode=modal&treatment=Deep+Tissue
- http://127.0.0.1:8768/?mode=embedded&treatment=Deep+Tissue
- http://127.0.0.1:8767/?view=treatments (existing site drawer integration, verified without modifying website source)

## Verification
- verification.json: 12 passes (three entry modes × 320/390/768/1440); six interactive flows through guest-details stage, no guest information or submission; Deep Tissue 90 min + Warm Stone = 105 min/$160; November–December boundary; practitioner selection/deselection, disclosure without selecting, no overflow or uncaught page errors. Browser intercepted non-read HTTP methods. Screenshots from initial successful pass; modal close position refined subsequently.
- followup.json: fixed modal close while scrolling; Escape restores focus; reopening succeeds; selecting Thai Massage changes background and asset responds.
- website-integration.json: actual website treatment CTA to background-free iframe verified at 390px (full viewport) and 1440px (780px right drawer); Aromatherapy selection preserved; host close works. Website worktree had concurrent edits; no website changes made here.
- Booking-scoped TypeScript check passed with separate apps directory excluded. Full repo typecheck remains blocked by apps/marketing/vite.config.ts missing @tailwindcss/vite. No dependency changes made. git diff --check passed.
- Not verified: real submission, confirmation delivery, concurrent conflict handling, notification delivery, screen-reader/contrast audit, Escape from within cross-origin iframe (parent owns drawer), public deployment. No backend modifications.

