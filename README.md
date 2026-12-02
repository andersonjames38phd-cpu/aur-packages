# AUR Scraper: Arch User Repository Packages and Votes

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/aur-packages)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.0005%20per%20package-brightgreen)](#pricing)

**Export Arch User Repository (AUR) packages with version, description, votes, popularity, maintainer, orphan and out of date flags, first submitted and last modified dates, license, keywords, dependencies, upstream URL and snapshot link.** Search by keyword, look up names or maintainers, or list the most voted and most popular packages. No API key.

The AUR lists 128,918 packages. 15,112 have no maintainer and 9,823 are flagged out of date.

**Try it now →** [apify.com/Turboextract/aur-packages](https://apify.com/Turboextract/aur-packages)

---

## Why this exists

- The AUR website shows 50 packages per page.
- Votes, popularity and out of date flags are hard to compare across packages.
- Finding orphaned packages to adopt means scrolling through thousands.
- Linux teams need AUR metadata in one sheet.

---

## Who this is for

- **Linux developers** checking how their AUR packages compare
- **Open source maintainers** finding orphaned packages to adopt
- **Security teams** auditing out of date packages and their sources
- **Software vendors** tracking how their apps are packaged for Arch
- **Researchers** studying community packaging

---

## What you get

```json
{
  "name": "yay",
  "version": "13.1.0-1",
  "description": "Yet another yogurt. Pacman wrapper and AUR helper written in go.",
  "votes": 2651,
  "popularity": 9.333,
  "outOfDate": false,
  "maintainer": "jguer",
  "orphaned": false,
  "firstSubmitted": "2016-10-05",
  "lastModified": "2026-10-28",
  "license": ["GPL-3.0-or-later"],
  "keywords": ["arm", "AUR", "go", "helper", "pacman", "wrapper", "x86"],
  "depends": ["pacman>6.1", "git"],
  "upstreamUrl": "https://github.com/Jguer/yay",
  "url": "https://aur.archlinux.org/packages/yay"
}
```

The sample is shortened. Rows also include the package base, submitter, out of date date, build and optional dependencies, provides, conflicts, snapshot link and install command.

---

## How it works

```mermaid
flowchart LR
    A[Search, names or maintainers] --> B[AUR daily package file]
    B --> C[Matching packages]
    C --> D[Votes, popularity, dates]
    D --> E[Rows]
```

---

## Quick start

1. Click **Try for free**.
2. Add **Search** words, like `nvidia`, or leave it empty for the most voted packages.
3. Optional: add **Package names**, like `google-chrome`, or **Maintainers**.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~aur-packages/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"sort": "popularity", "maxResults": 500}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/aur-packages").call(run_input={"searchQueries": ["vscode"]})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["name"], row["votes"], row["lastModified"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `searchQueries` | wayland | Words in names, descriptions or keywords |
| `packageNames` | – | Exact package names |
| `maintainers` | – | Every package of these maintainers |
| `sort` | votes | Votes, popularity, newest or recently updated |
| `includeOutOfDate` | true | Also include packages flagged out of date |
| `minVotes` | 0 | Skip packages with fewer votes |
| `updatedWithinDays` | 0 | Only packages updated in the last N days |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.0005 per package delivered.** 1,000 packages cost $0.50.

| Option | 1,000 packages |
|---|---|
| **AUR Scraper** | **$0.50** |
| Writing your own scripts | hours |
| Copying from the AUR website by hand | days |

---

## Common use cases

- **Adoption lists**: orphaned packages with many votes
- **Freshness audits**: out of date packages and how long they have been flagged
- **Vendor tracking**: how your app is packaged for Arch Linux
- **Trend spotting**: packages with the highest popularity right now
- **Datasets**: Linux packaging metadata for research or AI

---

## Tips for best results

- **Popularity** weighs recent votes more, so it shows what is hot now. **Votes** shows all time favourites.
- Packages ending in `-bin` ship prebuilt binaries, and `-git` builds from the latest source.
- Set **Sort** to `Newest submitted` for a daily feed of new AUR packages.

---

## Pairs well with

- [Flathub Apps](https://apify.com/Turboextract/flathub-apps): Linux desktop apps
- [Snap Store Apps](https://apify.com/Turboextract/snap-store-apps): Ubuntu snaps
- [Homebrew Packages](https://apify.com/Turboextract/homebrew-packages): macOS and Linux formulae with installs

---

## FAQ

**Do I need a key?** No. The actor reads the public AUR package file that the AUR publishes for tools.

**Does it cover the official Arch repositories?** No. It covers the AUR only.

**Does it include emails?** No. Rows show AUR user names only.

**What does popularity mean?** An AUR score that weighs each vote by how recent it is.

**How fresh is the data?** Daily. The AUR refreshes its package file often.

---

## SEO keywords

AUR scraper, Arch User Repository packages list, AUR package votes, Arch Linux package dataset, AUR API export, orphaned AUR packages, out of date AUR packages, Arch Linux AUR statistics

---

## Support

- Actor page: https://apify.com/Turboextract/aur-packages
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
