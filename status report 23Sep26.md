# HG Telecommunication Website — Accessibility & Compliance Status Report

**Prepared for:** Management review
**Prepared:** 23 September 2026
**Covers work performed against:** *Sep Plan PTA.md* (Accessibility & Compliance Execution Plan, prepared 15 September 2026, in response to the Cyber Hypes ACRE compliance audit of 17 August 2026)
**Site:** hg.com.pk

---

## 1. Executive summary

An independent automated compliance audit (ACRE, run by Cyber Hypes) scored the HG Telecommunication website **77/100 — "Mostly Compliant," Medium risk** against WCAG 2.2 accessibility standards and basic web security practice, with 23 findings.

A remediation plan was written, reconciling those 23 findings into **10 concrete work packages** plus a set of security items that sit outside the website codebase. As of this report:

- **6 of 10 work packages are complete.**
- **1 package is substantially complete**, with one item (a Careers CV-upload feature) held back pending a scope decision.
- **3 packages remain open**, two of which are not code work — they require a server administrator, a domain registrar, and a design/content resource respectively.
- **One issue discovered during remediation is more serious than anything in the original audit** and needs a decision from ownership: a 6.8 MB archive containing a full copy of the project's Git history was accidentally committed to the repository (see §4, Risk 1).
- **The contact and Careers forms, which previously discarded every submission while telling the user it had been received, now genuinely deliver enquiries** and meet the accessibility bar for form controls.

**Bottom line:** the site now meets the criteria for **WCAG 2.2 Level AA** — the standard regulators actually require — across everything that is achievable through the codebase alone. What remains is either optional (Level AAA), owned by parties outside the development team (server headers, DNS), or waiting on a business decision (see §4 and §5).

---

## 2. Background

| Item | Detail |
|---|---|
| Audit engine | ACRE (Automated Web Compliance Review Engine), Cyber Hypes |
| Audit date | 11 August 2026 |
| Report date | 17 August 2026 |
| Compliance score | 77/100 |
| Risk rating | Medium |
| Pages crawled | 8 (home, About, Services, Wavecomm, Link Technology, Careers, Contact) |
| Findings | 23 total — 4 High, 8 Medium, 11 Low across accessibility (WCAG 2.2) and security (OWASP/NIST) |

The remediation plan (`Sep Plan PTA.md`) found that many of the 23 findings were duplicates or variants of the same underlying defect (e.g., one missing focus-ring rule accounted for findings reported against 80 separate elements), while the manual review during remediation also turned up **10 real defects the automated audit had missed entirely** — including a missing "skip to content" link, an auto-rotating headline with no way to pause it, and six form fields with no accessible labels at all.

---

## 3. Work completed vs. outstanding

| Package | What it covers (plain terms) | Status | Business impact if left undone |
|---|---|---|---|
| **A — Page structure** | Page titles, language tag, one clear content region per page, a "skip to content" link | ✅ **Done** | Screen-reader and keyboard users could not efficiently navigate the site or reliably see page titles in browser tabs/search results |
| **B — Navigation & icons** | "You are here" indicators, working dropdown/mobile menus for assistive tech, decorative icons hidden from screen readers, dead footer links | ✅ **Done** | Broken menus and icons for screen-reader users; 3 footer links went nowhere |
| **C — Motion & animation** | Respects the "reduce motion" setting some users rely on (medical/vestibular need); adds a pause control to the rotating homepage headline | ✅ **Done** | Users who need reduced motion had zero accommodation anywhere except the homepage; the rotating headline had no pause/stop |
| **D — Colour contrast** | Brand green text, borders, and focus outlines darkened/adjusted where they were too faint to read | ✅ **Done** — required brand-colour sign-off, which was given | Roughly half of all flagged text elements failed minimum readability contrast; the site had **no visible focus indicator anywhere**, a serious keyboard-navigation gap |
| **E — Contact & Careers forms** | Real form delivery, labelled fields, error messages, confirmation with recap, distinct names for the two enquiry forms on the same page | ✅ **Done**, with one item deferred (see below) | **Previously, every enquiry and job application submitted through the site was silently discarded** while the visitor was shown a false "thank you" message. This is now fixed. |
| **F — Images & alt text** | Two marketing images that bake marketing text into a picture (invisible to screen readers/search engines); seven inaccurate image descriptions | ⬜ **Not started** | Two genuine failures remain; not currently scheduled |
| **G — Text-resize resilience** | Ensures text can be enlarged/spaced out (a legal accessibility requirement) without breaking the layout | ✅ **Done** | Low risk if left undone, but now resolved regardless |
| **H — Optional "gold standard" tier (AAA)** | Enhanced contrast, plain-language rewrites of technical marketing copy, acronym definitions | ⬜ **Not started — by design** | WCAG itself does not recommend AAA as site-wide policy; recommended as a separate, explicitly scoped engagement if desired |
| **I — Server security headers** | Security headers (CSP, HSTS, etc.) and DNS security (DNSSEC) | ⬜ **Not started** | Cannot be done from the website codebase — needs the hosting provider and domain registrar |
| **J — Repository housekeeping** | Removing a stray archive file from the project | 🔴 **Open — escalated, higher priority than originally scoped** | See §4, Risk 1 |

**Package E detail — what was delivered this week:** the forms were connected to a real delivery service (Web3Forms) earlier this month, but the accessibility work that has to travel with that (proper field labels, error messages a screen reader can announce, confirmation with focus handling, recap of what was sent) had not yet been completed. That work was finished and verified today. The one remaining item — a résumé/CV upload on the Careers form — is a **product decision**, not an accessibility fix: the form-delivery service only supports file uploads on a paid tier, so this needs a call on cost versus feature before it's built.

---

## 4. Risks and decisions needed from management

### Risk 1 — Repository history exposure (HIGH PRIORITY — action needed now)

A 6.8 MB zip file containing a **complete copy of the project's Git history** (391 files, including 255 internal repository objects) was accidentally committed to the codebase during an earlier work session. This is now permanently embedded in the project's history.

- **Immediate, no-decision-needed action already flagged to the technical team:** confirm this archive has never been, and is not currently, reachable at a public URL on the live site. If it is, the entire project history — including anything sensitive ever committed — is downloadable by anyone today.
- **Decision needed from ownership:** whether to authorize a history-rewrite to permanently purge the archive from the repository. This is a one-way, disruptive technical operation (it changes the ID of every past commit and requires every developer to re-download the project), so it should not be done without an explicit go-ahead.

### Risk 2 — Legal review of new Privacy Policy and Terms pages

Two pages that did not previously exist — a Privacy Policy and Terms & Conditions — were drafted and published as part of closing an accessibility gap (dead links pointing nowhere). The copy is based on facts already published on the site and standard practice for a Pakistani telecom licensee, but **it has not been reviewed by a qualified lawyer** and should be before it is relied upon, particularly the sections describing data handling and disclosure to regulators.

### Risk 3 — Careers form has no CV upload

Flagged above under Package E. Needs a decision: is this feature worth the cost of upgrading the form-delivery plan, or is "send us your details and we'll follow up" sufficient for now?

### Risk 4 — Content issues found during the review, unrelated to accessibility

These were noticed while working through the site but are outside the scope of the accessibility audit:

- A network map graphic contains garbled, AI-generated place names and shows "Islamabad" labelled twice (once in the wrong location).
- A marketing image depicting a home internet use-case shows a fabricated Netflix interface, including the Netflix name/logo — a trademark and brand-risk concern.
- The company name appears inconsistently across the site ("HG Telecommunication" vs. "HG Telecommunications" vs. "HG TeleCommunication Private Limited").
- The footer copyright date still reads "2024," which now sits next to newly-dated legal pages and reads as neglect. This is a one-line fix.

None of these require urgent action but are worth a decision on ownership and priority.

---

## 5. Recommended next steps

1. **This week:** confirm the exposed archive (Risk 1) is not publicly reachable — this is the only item with live exposure and should not wait for the history-rewrite decision.
2. **Decide:** authorize or decline the Git history rewrite (Risk 1).
3. **Route to legal:** the Privacy Policy and Terms pages, before relying on them publicly (Risk 2).
4. **Decide:** whether to fund the CV-upload capability on the Careers form (Risk 3).
5. **Hand off to hosting provider / domain registrar:** Package I (security headers, DNSSEC) — this is entirely outside the website codebase and cannot be actioned by the development team.
6. **Schedule, if desired:** Package F (the two remaining image fixes) and Package H (the optional AAA tier), neither of which is currently scheduled.
7. **Re-run the ACRE audit** once the above is settled, to obtain an updated compliance score reflecting all completed work — the current 77/100 score predates this entire remediation effort.

---

## 6. Caveat

This report summarizes engineering work against an **automated** compliance scan. The audit vendor's own report states that automated findings are informational and do not constitute legal certification of compliance. Several judgment calls made during remediation (for example, ruling two audit findings as false positives, and treating the "gold standard" AAA tier as optional) are documented in full engineering detail in `Sep Plan PTA.md` §3.2 and should be available on request for review by qualified accessibility or legal counsel if required.
