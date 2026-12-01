# Red Oak Studio — Website Production 01
Date: 2026-11-30
Research authority: mem-20261130T214613Z-0f72eeed
Baseline: c088d1b
Website revision: d139395
Private preview: http://127.0.0.1:8767/
Booking: http://127.0.0.1:8768/ (HEAD 6f7641d, with concurrent booking production changes in working tree)
## Executed
Existing editorial structure, palette and imagery preserved. Mixed-type wordmark reused from booking asset. Original PNGs retained; JPEG derivatives (~6.9 MB vs 33 MB original set). Live catalog fetch, treatment prices, enhancement pricing, booking native dialog with existing cross-origin iframe, treatment query handoff, short mobile viewport refinements, metadata, noindex/robots retained.
## Verification
Vite build and TypeScript passed. 12 page checks at 1440, 768, 390 and 320; 8 booking opens/closes, four Deep Tissue handoffs to dates; zero document horizontal overflow; zero recorded browser errors during tested flows. No reservations, communications or public deployment. Browser verification JSON and before/after screenshots adjacent.
## Limitations
Other CTA paths, full keyboard/assistive technology evaluation, final submit/notifications, shared-room collisions, production origin/CSP and SEO crawlability not verified. Native dialog close verified; Escape inside cross-origin iframe not independently verified. Existing catalog endpoint requires booking service available. Site uses query routes; route-specific titles are client-set, not production SSR metadata. No new photography introduced. Wordmark asset is reused from the booking branch, not independently checked against final Figma paths. Booking branch working tree was concurrently modified; embedded render reflects live app, not clean commit alone. Local review index is copied to dist/_review and may need copying again after rebuild.
