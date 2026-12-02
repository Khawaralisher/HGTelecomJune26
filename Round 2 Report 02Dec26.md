# HG Website — Round 2 report (2 December 2026)

For: Sher. Deadline: Friday 4 December 2026.

---

## ⚠️ Read first: two things only you can do

1. **The server's `.htaccess` was not in the folder.** Neither the live `.htaccess` nor `htaccess-staging.txt` was there, so I wrote a new `.htaccess` holding all the Round 2 rules. **Uploading it as it stands would wipe out the rules already on the server** (cPanel or PHP lines, redirects, the `.dc.html` rule). Before you upload:
   - open the live server's `.htaccess` in cPanel File Manager and copy everything in it;
   - paste it into the bottom section of the new `.htaccess`, marked *EXISTING SERVER RULES*;
   - if the server's `.dc.html` rule looks different from mine (section 3 of the file), keep the server's version and delete mine;
   - delete the line `HG-MERGE-PENDING` near the top, then run `make-deploy-zip.ps1` again;
   - do the same for staging, using the staging copy of the file.

   Until that line is removed, the zip script prints a red warning.
2. **Extracting a zip never deletes old files.** In cPanel File Manager, delete these by hand on **both live and staging**: `README.md`, `.thumbnail`, `tools/`, `screenshots/`, `uploads/`, plus any `.zip` files sitting in the site folder (`HG 29Sep26.zip` contains the whole `.git` folder). The new `.htaccess` also hides these paths as a safety net, but deleting them is the real fix.

---

## 1a. Leaked credentials: result

**No password or token was exposed.** I checked:

- `.git/config`: the remote is `https://github.com/Khawaralisher/HGTelecomJune26.git`, with no username, password or token in it.
- Git credential settings: these use Windows Credential Manager (`credential.helper=manager`), which stores logins in Windows, not in the `.git` folder.
- Every commit in the history (13 commits), searched for passwords, tokens, API keys and private keys.

**What was downloadable** (from June to September, while `.git` was on the server):

| Item | Risk | Action |
|---|---|---|
| GitHub repo address | Low | If the repo is **public**, everything was public anyway. If it is private, nothing more to do. No password to change. |
| Your email address (in commit details) | Low, spam only | None needed. |
| Web3Forms form key `2da5cff1-…` | Low. It is already visible in the page source of every page, by design. | Optional: in the Web3Forms dashboard, restrict the key to the `hg.com.pk` domain so it can't be reused elsewhere. |
| Internal planning notes (`Sep Plan PTA.md` and the earlier audit work) | Low to medium: internal detail about the site's weaknesses, now mostly fixed | None. Just be aware they could have been read. |

How it got there: the September upload zip (`HG 29Sep26.zip`) included the `.git` folder. The new `make-deploy-zip.ps1` makes that impossible: it refuses to build if any hidden file other than `.htaccess` gets in.

---

## 1d. Keep or remove

I searched every page, component, the runtime (`support.js`) and the stylesheets. **None of these is loaded by any page.**

| Item | Seen on | Decision | Why |
|---|---|---|---|
| `README.md` | live + staging | **Remove** | Developer note. Not used by the site. |
| `.thumbnail` | live + staging | **Remove** | Preview image for the design tool. Not used by the site. |
| `tools/` | live | **Remove** | Holds `verify-a11y.js`, a developer test script. Never loaded by a page. |
| `screenshots/` | staging | **Remove** | Two working screenshots. Not used. |
| `uploads/` | live + staging | **Remove** | Holds the content-extraction Word file and two text dumps of it. No page uses them, and they are internal documents. Since it is removed, no extra `.htaccess` is needed inside it. |

Also left out of the zip: four design-tool leftovers inside `_ds/` (`_ds_bundle.js`, `_ds_manifest.json`, `_adherence.oxlintrc.json`, `readme.md`). No page loads them.

Kept even though unused: `assets/img/engineers-client.webp`, `assets/img/noc-team.webp` and `assets/logo/hg-monogram-dark.png`. They are small and harmless, and the design team may want them.

---

## Images that contain text (ACC-02 / ACC-03)

I didn't edit any image. Each one's alt text now includes the words in it, plus a description.

| Image | Used on | Text found in the image | Action taken | Design team needed? |
|---|---|---|---|---|
| `noc-operations.webp` | About | "HG TELECOMMUNICATIONS" (wall signs ×3, top of the video wall); "Network Operations" (small, on screen) | Alt text includes "HG Telecommunications" and describes the operations centre | No. Short logo text only. Note: the image says Telecommunication**s**, but the company name is Telecommunication. |
| `fibre-network-map.webp` | Home (×2), Services | "HG TELECOMMUNICATIONS"; heading **"FIBRE-OPTIC NETWORK - PAKISTAN"**; **"Karachi, Lahore, Islamabad, Peshawar, Quetta, Multan"**; map labels | Alt text includes the heading and all six cities | **Yes, urgently.** It's a heading baked into the image, and several map labels are **garbled nonsense** ("Marane Fahcon", "Eartom", "Mamm", "Murrcfi", "Kohahan"). "Islamabad" also appears a second time where Hyderabad should be. Needs a corrected, text-free version, with the heading and city list moved into the page. |
| `hg-logo-commitment.webp` | Home | "HG TELECOMMUNICATION PRIVATE LIMITED" with the HG logo on the glass | Alt text includes the words and describes the building | No. Logo text. |
| `global-network.webp` | Link Technology | No readable words. HG logo, Link Technology logo, plus tiny unreadable labels on the globe | Alt text describes the globe and both logos | Optional: the tiny labels are illegible filler. Remove them if a new version is made. |
| `explore-voice-internet.webp` | Home, Services | Logo "HG TELECOMMUNICATION PRIVATE LIMITED"; headline **"HG Voice Internet"**; tagline **"Pakistan's Largest & Fastest-Growing Fibre Network."** | Alt text includes the headline and tagline word for word | **Yes.** It's a poster: headline and tagline are baked in. Needs a text-free version, with the words moved into the page. |
| `wavecomm-residential-ftth.webp` | Wavecomm | "WAVECOMM" (logo on the TV); "NETFLIX" and menu text on the TV | Alt text mentions the Wavecomm logo and describes the family scene | Recommended: the **Netflix logo is someone else's trademark**. Ask for a version without it. |
| `wavecomm-business-video-conference.webp` | Wavecomm | "COMMUNICATION" (on the wall screens); "HG" on lanyards and shirts | Alt text includes "Communication" and describes the scene | No. Note: the old alt text said "video conference", but the picture shows an operations room, so I corrected the description. |

---

## Security headers and the CSP

Added to `.htaccess` exactly as specified: HSTS for one year (**without** `includeSubDomains`), X-Frame-Options, X-Content-Type-Options, Referrer-Policy and Permissions-Policy.

**Content-Security-Policy.** I audited what the site actually loads. Everything (scripts, styles, fonts, images, page components) comes from hg.com.pk itself. The only outside connection is the two contact forms sending to Web3Forms. There are no maps, iframes, social embeds or outside fonts. Policy:

```
default-src 'self'; script-src 'self' 'unsafe-eval'; style-src 'self' 'unsafe-inline';
img-src 'self'; font-src 'self'; connect-src 'self' https://api.web3forms.com;
form-action 'self'; frame-src 'none'; frame-ancestors 'self'; object-src 'none';
base-uri 'self'; worker-src 'none'; manifest-src 'self'; upgrade-insecure-requests
```

**Compromises (only two, both unavoidable with this runtime):**

1. **`'unsafe-eval'` for scripts.** The page runtime (`support.js`) turns each component's code into a working function in the browser using `new Function()`. Without this the site is blank. Removing it would mean pre-building the site with a build tool, which is a bigger project.
2. **`'unsafe-inline'` for styles only.** The pages use a few hundred inline `style="…"` attributes, and the runtime injects `<style>` tags. Inline **scripts** remain blocked, and that is the protection that matters most.

**Two small code fixes were needed so the policy produces no console errors.** The runtime checked every template placeholder such as `onClick="{{ submit }}"` against the policy, which logged 15 to 20 errors per page. I patched `support.js` so it no longer does that. I also rewired the homepage's Pause/Play button the same way. Both still work and were tested with mouse and keyboard.

**Testing.** I served the contents of `hg-deploy.zip` through a local server that sends exactly these headers, then opened every page in Chrome. On Home, About, Services, Link Technology, Wavecomm, Careers, Contact, Privacy and Terms: **0 policy violations, 0 console errors, 0 broken images, no blank pages.** The only console line left appears on made-up addresses, where Chrome notes the page returned "404 Not Found". That is the correct behaviour.

---

## Accessibility changes

- **ACC-01 Header and footer contrast.** The header is now solid white instead of see-through, so it can't wash out over the hero image. Nav links are the darkest heading colour, and hover uses a darker green. Measured in Chrome: **every header link is 5.75:1 or better** (most are 15.7:1), on desktop and mobile. Footer social icons are now white inside a bright green outline: **icon 13:1, outline 7.95:1** (was 1.00:1). Hover and keyboard focus fill the icon green and keep 4.7:1. Note: the source colours were already above 4.5:1. The audit's low numbers almost certainly came from the see-through blurred header, which testing tools can't measure. Making it solid removes that problem.
- **ACC-02/03 Images of text.** See the table above.
- **ACC-04 Reduced motion.** The global rule is now exactly as specified. It explicitly names the runtime's loading shimmer (`sc-shine`, `.sc-pl`, `html.sc-dc-streaming`), both in the stylesheet and inside `support.js`, so it applies even before the stylesheet loads. The JavaScript animations (rotating headline and number counters) already checked `prefers-reduced-motion`. Tested with reduced motion on: no animations running, and the headline stays still.
- **ACC-05 Text size.** There is a new "Text size A− A A+" control in the footer's bottom bar on every page, with five steps from 87.5% to 150%. The buttons have spoken labels ("Decrease text size" and so on), and the new size is announced. The choice is saved, wrapped in try/catch, and applied on the next page **before** it draws, so nothing jumps. All 225 font sizes on the site now follow one root setting (`--hg-font-scale`), and at the default size the site looks exactly as before. Tested: the headline grows from 62px to 77.5px at 125%, the size carries over to the next page, and Reset clears it.
- **ACC-06 Capitals and abbreviations.** Every heading and label flagged in the audit (Contact, About, Other Pages, Companies, Get in touch, Pakistan LDI License Holder) was **already typed in normal case** and only displayed in capitals by CSS. The one exception was "PVT LTD" in the footer copyright, which is now "Pvt Ltd". So the source now matches the brief. One honest caveat: some screen-reader and browser pairings (notably Chrome) still announce the displayed capitals. A complete fix would mean dropping the capitals styling, which is a design decision. Abbreviations are now marked up with their full meaning: FTTH (Fibre to the Home), LDI (Long Distance and International), NOC (Network Operations Centre) and PTA (Pakistan Telecommunication Authority). I marked the first use on each page plus the header's Wavecomm menu. Each one has a fine dotted underline and a **branded tooltip** with the full meaning. It opens on mouse hover, on keyboard focus (Tab), and on a tap on phones, and closes with Escape or a tap elsewhere. Screen readers always read the full meaning (e.g. "LDI (Long Distance and International)"). This replaces the browser's built-in tooltip, which needed the mouse to hold still and never appeared for keyboard or touch users.

Also added: the HG monogram as the browser-tab icon (it removes a "favicon not found" console error).

---

## How to deploy (for Sher)

1. **Merge `.htaccess` first.** See "Read first" at the top. Do it for live and for staging.
2. In the website folder on your PC, right-click `make-deploy-zip.ps1` and choose **Run with PowerShell**. Or, in a PowerShell window in that folder, run:
   `powershell -ExecutionPolicy Bypass -File .\make-deploy-zip.ps1`
3. It creates **`hg-deploy.zip`** and lists everything it left out. There must be **no red warning**.
4. **Staging first.** In cPanel File Manager, open `/public_html/staging.hg.com.pk`, upload `hg-deploy.zip`, right-click it, choose **Extract**, and accept overwriting. Then delete `hg-deploy.zip` from the server.
5. Delete the old files listed in "Read first", point 2.
6. Run the checks below against staging (use `https://staging.hg.com.pk`). If anything is wrong, stop.
7. Repeat steps 4 and 5 in `/public_html/hgcom` for the live site, then run the checks on `https://hg.com.pk`.
8. If something breaks, re-upload the previous `.htaccess` to roll back the headers. The page files are safe to leave.

## Checks to run after uploading

| Check | How | Pass looks like |
|---|---|---|
| New headers are live | `curl -I https://hg.com.pk/`, then `curl -I https://hg.com.pk/About.dc.html` | Both show Strict-Transport-Security, X-Frame-Options, X-Content-Type-Options, Referrer-Policy, Permissions-Policy and Content-Security-Policy. Run the second one because nginx sits in front of Apache and can serve some files without Apache's headers. |
| `.dc.html` still served as HTML | the second curl above | `content-type: text/html` |
| Private files are hidden | Open `https://hg.com.pk/.git/config` and `https://hg.com.pk/README.md` | Both show the branded "page not found" page (status 404) |
| Branded 404 works at any depth | Open `https://hg.com.pk/made-up-page` and `https://hg.com.pk/a/b/c/made-up` | The HG "Sorry, we can't find that page" page, with logo and styling intact |
| No console errors | Open each page with F12, Console tab: Home, About, Services, Link Technology, Wavecomm, Careers, Contact, Privacy, Terms | Console is empty. No red "Content Security Policy" lines. |
| Forms still send | Send one test message from the Contact page and one from the footer | "Message sent" appears and the email arrives |
| Text size | Click A+ twice, then open another page | Text stays larger. Click A to reset. |

HSTS reminder: once this header is live, browsers will insist on HTTPS for hg.com.pk for a year. The SSL certificate must stay valid. This doesn't affect the Microsoft 365 or other subdomains.

---

## Change log for the client email

> **Website updates, December 2026**
>
> - **Security improvements to the hosting setup**: internal development files have been removed from the server and are now blocked from public access, and modern browser security protections are now switched on for the whole site.
> - **A new "page not found" page** in HG branding, with links back to the home page and the contact page, in place of the plain server error.
> - **Easier to read**: the top menu and footer links now have stronger contrast, and the social media icons in the footer stand out clearly.
> - **Adjustable text size**: visitors can make the text larger or smaller with the new "Text size" buttons at the bottom of every page, and the site remembers their choice.
> - **Calmer for sensitive visitors**: people who turn off animations in their device settings now see a fully still website.
> - **Better for screen-reader users**: images now have fuller descriptions, including any words shown in them. Abbreviations such as FTTH, LDI, NOC and PTA now show their full meaning when you point at them, tap them on a phone or reach them with the keyboard.
> - **Site icon**: the HG logo now appears in the browser tab.
>
> Two images (the fibre network map and the "HG Voice Internet" poster) have words built into the picture. We recommend new versions with the text moved onto the page. The network map also has some mislabelled cities that should be corrected.

---

## Files changed or added

Added: `.htaccess`, `404.html`, `make-deploy-zip.ps1`, `hg-deploy.zip` (build output, now in `.gitignore`), this report.
Changed: `SiteHeader.dc.html`, `SiteFooter.dc.html`, `support.js` (two marked "HG local patch" blocks plus one parsing fix), all page files (font-size scale, alt text, abbreviations, tab icon), and the design-system files `typography.css`, `motion.css` and `a11y.css`.
Nothing has been committed to git.
