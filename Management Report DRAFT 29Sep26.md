# HG Telecommunication Website — Accessibility & Compliance: Progress Report

**DRAFT for management review** · **Prepared:** 29 September 2026 · **Site:** hg.com.pk
**Builds on:** Status report of 23 September 2026 · **Measured against:** ACRE audit (Cyber Hypes), 11 August 2026

---

## 1. Where we stand

The August audit scored the site **77 / 100 ("Mostly Compliant", Medium risk)**. Since then, the development team has fixed everything that can be fixed inside the website itself at the standard regulators expect (WCAG 2.2 Level AA), with a small number of minor gaps listed below.

| | |
|---|---|
| **Fixed and verified** | Page structure, navigation, motion control, colour contrast, and the contact/enquiry forms |
| **Small fixes still to make** (≈ half a day) | Two form-message and touch-target tweaks |
| **Needs a work decision or a specialist** | Two marketing images, server security settings, optional "gold standard" tier |
| **Needs a management decision** | 4 items — see §4 |
| **Not yet re-audited** | The 77/100 score predates all the fixes. A fresh audit will show the real position. |

**Most important change since August:** the contact and Careers forms used to discard every enquiry while telling the visitor it had been received. They now deliver real messages to the company.

**Most urgent open issue:** a zip file containing the project's complete change history was accidentally committed to the website's code repository. We need to confirm today that it cannot be downloaded from the live site (§4, Decision 1).

## 2. Progress by work area

| Area | Plain-language summary | Status |
|---|---|---|
| Page structure | Page titles, language, "skip to content" link for keyboard users | ✅ Done |
| Navigation & icons | "You are here" markers, working menus for assistive tech, dead footer links removed | ✅ Done |
| Motion | Respects "reduce motion" settings; homepage headline can be paused | ✅ Done |
| Colour contrast | Brand green darkened where text was hard to read; visible focus outline added | ✅ Done (brand sign-off given) |
| Contact & Careers forms | Real delivery; labelled fields; clear error messages; confirmation with recap | ✅ Done, with one small fix outstanding (§3) |
| Text resizing | Layout holds up when users enlarge or space out text | ✅ Done |
| Images containing text | Two marketing images have their wording baked into the picture, so screen readers and search engines can't read it; several image descriptions are inaccurate | ⬜ Not started |
| Server security settings | Security headers on the live server; DNS security | ⬜ Not started — outside the website code |
| "Gold standard" tier (AAA) | Extra-strict contrast, plain-language rewrites, acronym explanations | ⬜ Not started, by design (optional) |
| Repository housekeeping | Remove the accidental archive file | 🔴 Open — see Decision 1 |

## 3. What is still to do

**A. Small technical fixes — development team, about half a day**
1. **Form error messages:** neither form is set to use our own error messages, so a browser pop-up may show instead of the clear, accessible message. One-line change per form, then a quick browser test. *(Recorded as complete in the 23 Sep report; this is a correction to that.)*
2. **Footer social icons** are 40 px; increasing to 44 px meets the stricter touch-target guideline.
3. **Footer year** still reads "© 2024" — one-line fix.
4. **Image descriptions:** seven alt-texts are inaccurate or generic (e.g. "Data center").

**B. Work needing a designer or content writer**
5. **Two images with baked-in text** (the "HG Voice Internet" poster and the fibre-network map) need to be rebuilt so the wording is real, readable text. ~1 day.

**C. Work outside the website — hosting provider and domain registrar**
6. **Security headers** (protect against common web attacks) — must be set on the server. No configuration exists yet.
7. **DNS security (DNSSEC)** — registrar setting.
8. Remove an unused external-script reference in the code (10-minute cleanup).

**D. Optional / scope to confirm**
9. AAA-level items: 7:1 contrast, a text-spacing/reading-mode toggle, acronym tooltips (notably "LDI", which is never spelled out anywhere on the site), plain-language rewrite of dense copy.
10. **Careers CV upload** — needs a paid plan on the form service; see Decision 3.

## 4. Decisions needed from management

| # | Decision | Recommendation | Why |
|---|---|---|---|
| **1** | **Accidental archive in the repository.** Confirm it is not publicly downloadable now; then approve or decline a history purge. A second archive (`HG 29Sep26.zip`) has since been created and should not be added to the repository. | Confirm today; approve the purge after that check. | If reachable, the entire project history is downloadable by anyone. The purge changes every past commit ID, so it needs explicit approval. |
| **2** | **Legal review** of the new Privacy Policy and Terms pages (drafted by us, never reviewed by a lawyer). | Route to legal counsel before relying on them publicly. | They describe data handling and regulator disclosure. |
| **3** | **CV upload on the Careers form** — pay for the form-service tier that allows attachments, or keep "send your details" only. | Keep as-is until hiring volume justifies the cost. | No roles are currently published. |
| **4** | **Scope of the optional AAA tier** and whether to fund image rebuilds. | Fund the image rebuild (small, fixes real failures); treat AAA as a separate engagement. | AAA is not required by regulators. |

Also worth ownership's attention, unrelated to accessibility: the network map contains garbled AI-generated place names ("Islamabad" appears twice); a home-internet image shows a fabricated Netflix interface with its logo (trademark risk); and the company name is written three different ways across the site.

## 5. Recommended next steps

1. **Today:** confirm the archive is not publicly reachable (Decision 1).
2. **This week:** development team completes the small fixes in §3A; send legal the Privacy/Terms pages.
3. **This week:** ask the hosting provider to apply security headers and the registrar to enable DNSSEC.
4. **Then:** commission the two image rebuilds and correct the alt-texts.
5. **After the above:** re-run the ACRE audit to obtain an updated score.

## 6. Appendix — checklist tally

A detailed item-by-item check against the ACRE remediation checklist (`Checklist Verification 29Sep26.md`) found:

| Result | Count |
|---|---|
| Complete | 11 |
| Partially complete | 6 |
| Not done | 6 |
| Not applicable to this site | 2 |
| Outside development scope (copywriting; DNSSEC) | 2 |

**11 of 23 applicable items complete.** The unfinished items are mostly the optional AAA tier (5 of the 12 open) and the server-side security work, rather than core accessibility.

*Note:* the checklist supplied was written for a different codebase (a React site). Each item was mapped to its equivalent here; items with no equivalent (a newsletter form, plan cards) are marked not applicable.

## 7. Caveat

This report is based on inspection of the code and an internal verification script. It has not been confirmed by a fresh ACRE audit or by testing with screen-reader users. Automated audits are informational and are not a legal certification of compliance.
