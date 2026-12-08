# ACRE Compliance Checklist — Verification Report

**Verified:** 29 September 2026 · **Against:** ACRE audit (11 Aug 2026) remediation checklist
**Codebase checked:** `HG Telecommunications website` (hg.com.pk) — working tree, including uncommitted edits to `GetInTouch.dc.html`, `SiteFooter.dc.html`.

## Read this first — the checklist and this repo don't match

The checklist describes a **React 18 + Vite + Tailwind** site (`wavecom.com.pk`) with `ContactFormSection.jsx`, `QuerySection.jsx`, `NewandUpdates`, `SatelliteInternetPage`, `PackageCard`, a newsletter form, and `vercel.json`. **None of those exist in this repo.** This is a static HTML site built from `*.dc.html` components (`SiteHeader`, `SiteFooter`, `GetInTouch`, `PageHero`, …) with no build step, no Tailwind, no `vercel.json`.

Each item was therefore checked against the **nearest equivalent in this repo**. Where a checked-for feature simply doesn't exist here (newsletter form, news cards, plan cards, "Wavecomm User ID" field) that is stated as N/A rather than counted as pending. If the checklist was meant for a different project, its results should be re-run against that repo.

Also note: this repo's own plan (`Sep Plan PTA.md`) uses a **different ACC numbering** (e.g. its ACC-19 = abbreviations, ACC-20 = reading level). Checklist IDs are used below.

Only **2 forms exist**: the enquiry form (`GetInTouch.dc.html`, shown on Contact and Careers) and a footer "Get in touch" form (`SiteFooter.dc.html`). Both use Web3Forms.

---

## Status table

| ID | Status | File(s) checked | Notes |
|---|---|---|---|
| **ACC-01** Link purpose | **Done** | `SiteFooter.dc.html:44`, `LinkTechnology.dc.html:43` | Icon-only social links carry `aria-label`; the `target=_blank` partner link has visible text. No news/satellite pages exist. Minor: no "opens in new tab" hint. |
| **ACC-02** Error identification | **Partial** | `GetInTouch.dc.html:87–171`, `SiteFooter.dc.html:92–100,144–150` | Per-field text errors with `role="alert"`, `aria-invalid`, `aria-describedby`, focus to first error — all built. **Gap:** neither `<form>` has `noValidate`, and inputs have `required`/`type=email`, so the browser's native popup will likely fire first and pre-empt the custom messages. Needs a browser test; fix is one attribute per form. |
| **ACC-03** Redundant entry | **Done** | `GetInTouch.dc.html`, `SiteFooter.dc.html` | Both forms are single-step; nothing is asked twice. |
| **ACC-04** Non-text contrast | **Done** | `tools/verify-a11y.js` (223 pass / 0 fail), `SiteFooter.dc.html:44` | Brand green darkened (Package D, sign-off given); focus ring added; white-on-brand fills fixed. Checked by script, not by pixel measurement of all 38 controls. |
| **ACC-05** Autocomplete | **Done** | `GetInTouch.dc.html:~88,93`, `SiteFooter.dc.html:92,97` | `name` and `email` inputs have `autocomplete="name"`/`"email"`. No phone field exists. Message field uses `off` (correct). |
| **ACC-06** Images of text | **Not Done** | `assets/img/explore-voice-internet.webp`, `fibre-network-map.webp` (used `index.html`, `Services.dc.html`) | 2 genuine failures remain (poster with baked-in headline/tagline; map with baked-in labels). Other flagged images judged exempt/photos in `Sep Plan PTA.md` §F. Package F "not started". |
| **ACC-07** Contrast minimum | **Done** | `tools/verify-a11y.js`, design-system tokens | Package D complete; script-verified. Hero/plan-card items in the checklist don't exist here. |
| **ACC-08** Target size min (24px) | **Done** | `SiteFooter.dc.html:44` (40×40), `SiteHeader.dc.html:64` (min-h 46) | All controls ≥ 24px. |
| **ACC-09** Error suggestion | **Partial** | `GetInTouch.dc.html:141–147` | Messages are good ("Enter a valid email address.", "Please enter your name."). Same `noValidate` caveat as ACC-02. |
| **ACC-10** Hover/focus dismissible | **Done** | `SiteHeader.dc.html:27,148–170` | Companies dropdown: Esc closes and returns focus, 280 ms grace delay keeps it open while hovered, `aria-expanded`/`aria-controls` wired. |
| **ACC-11** Status messages | **Partial** | `GetInTouch.dc.html:~65,87`, `SiteFooter.dc.html:~70` | Success panel has `role="status"` and receives focus; errors use `role="alert"`. Works, but success announcement relies on moving focus rather than a persistent live region; acceptable, low risk. |
| **ACC-12** Legal/financial errors | **N/A – Done** | all forms | No payment or legal-commitment flow exists. |
| **ACC-13** Images of text (strict) | **Not Done** | as ACC-06 | Same two images. |
| **ACC-14** Enhanced contrast 7:1 | **Not Done** | — | AAA tier (Package H) "not started — by design". Not verified at 7:1. |
| **ACC-15** Nearby help | **N/A** | — | No "Wavecomm User ID" or complex field in this site; fields are name/email/message. |
| **ACC-16** Location indicator | **Done** | `SiteHeader.dc.html:25,37,60,82`, `PageHero` breadcrumb | `aria-current="page"` on nav; breadcrumb `<nav>` with `<ol>`. |
| **ACC-17** Review-and-confirm | **Partial** | `GetInTouch.dc.html:~66–71`, `SiteFooter.dc.html:~73–78` | Post-submit **recap** of what was sent exists; there is no pre-submit review step. Likely acceptable for an enquiry form; confirm client wants it. |
| **ACC-18** Text presentation control | **Not Done** | — | No reading-mode toggle. AAA; confirm whether to scope. Text-spacing resilience (Package G) is done. |
| **ACC-19** Landmarks / icon labels | **Done** | `index.html:45`, `SiteHeader.dc.html:15,23,80`, verify script | `<header>`, `<main id=main-content>`, `<nav>` (Primary/Mobile/breadcrumb), footer, skip link; icon buttons labelled; SVGs `aria-hidden`. |
| **ACC-20** Pronunciation aid | **Not Done** | grep for `abbr` in all pages | No `<abbr>`. "LDI" is never expanded anywhere on the site (highest-value fix per the plan). AAA. |
| **ACC-21** Reading level | **Not Done — non-dev scope** | — | Copywriting; still outstanding. Not counted below. |
| **ACC-22** Target size 44px | **Partial** | `SiteFooter.dc.html:44` | Footer social icons are 40×40 (below 44). Header/form buttons ≥ 46px. Increase 40→44 to close. |
| **SEC-01** Security headers | **Not Done** | no `vercel.json`, `_headers`, or CSP `<meta>` | No headers configured. Repo is a static site; headers must be set at the host (or a `<meta>` CSP added, which can't cover X-Frame-Options). Package I. |
| **SEC-02** SRI | **Partial / mostly N/A** | `support.js:991`, `assets/vendor/` | React is self-hosted (no CDN tags). Only external script URL is unpkg Babel in `support.js`, documented as never loaded. No `integrity` on it; either add SRI or delete the dead line. |
| **SEC-03** DNSSEC | **Non-dev scope** | — | Registrar/DNS setting — confirm with IT. Not counted below. |
| **Forms — Web3Forms wired** | **Done** | `GetInTouch.dc.html:164`, `SiteFooter.dc.html:186` | Both forms POST to Web3Forms with honeypot, sending/error states. **Issue:** the access key is hard-coded in the client source (`2da5cff1-…`) — normal for Web3Forms (keys are public by design) but there is no env var; restrict the key by domain in the Web3Forms dashboard. |
| **Forms — client validation** | **Done** | `GetInTouch.dc.html:141–147` | Required + email-format checks. No phone field. |

---

## Summary

- **Applicable items: 23** (excludes ACC-12 and ACC-15 as N/A, and ACC-21 / SEC-03 as non-dev scope).
- **Done: 11** — ACC-01, 03, 04, 05, 07, 08, 10, 16, 19, Web3Forms wiring, client-side validation
- **Partial: 6** — ACC-02, 09, 11, 17, 22, SEC-02
- **Not Done: 6** — ACC-06, 13, 14, 18, 20, SEC-01
- **N/A: 2** (ACC-12, ACC-15) · **Non-dev scope: 2** (ACC-21 copywriting, SEC-03 DNSSEC)

**11 / 23 applicable items complete, 6 partial, 6 not done.**

## Recommended next actions (small, high value first)

1. **Add `noValidate` to both forms** (2 lines) so the custom, accessible error messages actually display — closes ACC-02/09.
2. **Footer social icons 40 → 44px** — closes ACC-22.
3. **Images of text:** rebuild `fibre-network-map` as inline SVG and replace `explore-voice-internet` poster with live text + photo — closes ACC-06/13. Also fix the 7 inaccurate alt texts listed in `Sep Plan PTA.md` §F.
4. **Security headers:** decide hosting target, then add headers there (SEC-01). Delete the dead Babel unpkg line in `support.js` (SEC-02).
5. **Add `<abbr title>` for LDI and other acronyms** (ACC-20), if AAA is in scope.
6. Confirm with the client whether ACC-14/17/18 (AAA / pre-submit review / reading-mode) are wanted at all.

## Caveats

- Checks were **static code reads** plus the repo's own `tools/verify-a11y.js` (223 pass, 0 fail). No browser, screen reader, or contrast-meter testing was run; ACC-02 in particular should be tried in a browser.
- The **ACRE audit was not re-run**; the 77/100 score predates all remediation.
- Unresolved items from the 23 Sep status report still stand: the committed `HG Zip 29June26.zip` containing git history (and a new untracked `HG 29Sep26.zip` — do not commit it), unreviewed legal pages, the Netflix-branded image, and the 2024 footer copyright.
