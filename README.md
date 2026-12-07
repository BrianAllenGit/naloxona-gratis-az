# Naloxona gratis · Free naloxone (Arizona)

A free, ad-free, zero-tracking, Spanish-first page (Spanish and English). One job: where to get naloxone (Narcan) free or without a prescription in Arizona. Medical and legal wording is quoted from ADHS, the City of Phoenix, Sonoran Prevention Works and azleg.gov; our own plain-word lines are labeled. No build step: plain HTML, CSS and one small JS file.

Status: private draft. Planned address once shipped: https://camino.earth/naloxona-gratis-az/

Facts and how each was checked: [docs/SOURCES.md](docs/SOURCES.md). Spanish that needs a native read: [docs/NEEDS-NATIVE-READ.md](docs/NEEDS-NATIVE-READ.md). Check results: [docs/audit-report.txt](docs/audit-report.txt).

Privacy: no cookies, no storage, no analytics, no ads, no outside scripts or fonts; a strict Content Security Policy blocks outside requests. Language lives only in the address (`?lang=en`).

Audit: `tools/audit.sh` runs in the Playwright Docker image (axe, overflow, screenshots, icons, og image, Lighthouse). No dependencies are added to the repo.

License: MIT, see `LICENSE`.
