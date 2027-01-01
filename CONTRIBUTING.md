# Contributing

Thanks for helping improve Awesome AirPlay. This is a curated list of useful, accessible resources, not a complete directory or an advertising opportunity.

## Guidelines

- Make sure the item is directly related to AirPlay, RAOP, AirPlay 2, AirPlay-compatible receivers, senders, bridges, debugging, or defensive security research.
- Prefer projects that are maintained, documented, and useful to someone building or troubleshooting an AirPlay setup. Open-source code must have real practical, development, or research value; a repository alone does not qualify. Clearly disclose pre-alpha status, missing proprietary runtime components, and unsupported current hardware/OS combinations.
- **Free or meaningful freemium only:** Paid-only resources are not eligible. Commercial or proprietary software may be listed if at least one core function provides genuine, ongoing free value. Optional paid upgrades are acceptable. Trials, demos, previews, and introductory credits intended solely for evaluating a paid product do not qualify. Assess limits in context: a recurring allowance must support a practical AirPlay workflow, not merely a few minutes of interrupted playback. Ad-supported access can qualify if it remains genuinely useful. Disclose the free features and actual limits, with first-party evidence.
- Add one link per pull request when possible.
- **Update [COMPATIBILITY.md](COMPATIBILITY.md) in the same PR** whenever a README entry is added, removed, renamed, or its URL/capabilities change. Keep its Markdown tables contiguous: a blank line inside a table makes following resource rows render outside it.
- For intentional resource additions, removals, renames, URL or category changes, also update the reviewed [catalog inventory](tests/catalog-baseline.json). This third snapshot prevents identical accidental deletions in README and matrix from passing CI. Do not edit it for descriptions or capability-only corrections.
- Use this format:

```md
- [Name](https://example.com/) - `Open Source` `Free` · `AirPlay 2` — Short useful description.
```

- Keep descriptions concise, neutral, and ending with a period.
- Put verified labels before the em dash (—) introducing the description. Separate an optional protocol label with ` · `, and avoid repeating obvious label content.
- Put eligible freemium tools in the most relevant functional section and avoid affiliate links. Disclose author, commercial, or affiliate connections.
- Put eligible abandoned or mainly historical projects in the Historical Projects section. Remove resources that no longer provide meaningful free access.
- Do not add piracy, cracked apps, exploit code, or instructions for attacking devices.
- Check that every link works before opening a pull request. Use canonical HTTPS URLs; do not add plain HTTP resource links. Verify app-platform restrictions against the official store page.

## Resource Labels

Use the same inline-code labels and definitions as the [README](README.md#resource-labels):

- `Open Source`: publicly available source code **with an explicit open-source license**. A GitHub repository or source-available, non-commercial-only license is not sufficient.
- `Free`: core functionality or the linked informational resource is freely available without payment.
- `Freemium`: at least one useful core function is available for regular use without payment; optional paid features or reasonable usage limits are acceptable.

For applications and services, assign `Free` or `Freemium` and include `Open Source` only if its license supports that claim. Optionally add **one** verified protocol label after a middle dot (` · `): `AirPlay 1`, `AirPlay 2`, `AirPlay 2 (Legacy)`, `RAOP`, or `Custom Protocol`. Use **at most three** inline-code labels (license, price, protocol). Functional labels like `Audio`, `Video`, `Multiroom`, `Screen Mirroring` and `Control` belong in prose and the matrix, not the compact README tag row.

Do not apply a version badge to discovery-only modules or UI toggles which do not implement a streaming protocol; describe their role in prose and the matrix. Distinguish AirPlay 2 streaming from legacy-mode support and AirPlay 2 pairing/control. Note limited HLS, DRM restrictions, audio-only, mirroring-only, and build/platform constraints in [COMPATIBILITY.md](COMPATIBILITY.md). When evidence is insufficient, use `?` in the matrix and omit the protocol badge in the README; unverified is not unsupported.

For documentation, research, specifications, or tutorials, `Free` may be appropriate if the linked content is publicly accessible; do not apply `Open Source` merely because a webpage is readable. Do not label entries under Related Awesome Lists.

Check the project's licensing and pricing pages, official app-store listing, and/or repository license before claiming a label. If a pricing model cannot be verified, defer inclusion rather than guessing; omit uncertain license or protocol labels. For partial multiroom support distinguish clock synchronization, actual coordinated playback and unfinished work; multiple sessions alone are not multiroom. Mention important restrictions (such as non-commercial-only licenses or time-limited trials) in the description where useful. Do not include paid-only resources or products whose only free access is a trial or demo. For `Freemium` entries, document the actual free features, time limits, cooldowns, ads, or other consequential restrictions. A useful recurring free workflow must be demonstrated; the label is not a substitute for editorial review.

## Quality Bar

This is a curated list, not a complete directory. A good entry should answer at least one of these questions:

- Does it solve a real AirPlay setup problem?
- Does it help developers understand or implement the protocol?
- Does it help users debug discovery, pairing, latency, or streaming issues?
- Does it document security risks in a responsible, defensive way?

## Running Checks

Run all checks before submitting:

```sh
node --test tests/*.test.mjs
node scripts/check-compatibility.mjs
bash scripts/check-links.sh
```

CI also runs awesome-lint 2.3.0 using a temporary Markdown-compatible version of the centered HTML title and badge. Run the workflow's lint step for the equivalent local check.

The compatibility check verifies matching README/matrix names and URLs against a separately committed inventory, flags duplicate URLs and unregistered or duplicate section headings, unsupported list markers, exact table headers/separators/row continuity, README contents anchors, badges and positive protocol claims. New resource sections must be added to the checker's category map. Tests cover malformed data as well as known recent entries. Linkguard checks repository-local Markdown references, images and heading anchors; CI uses the same pinned version. The wrapper also rejects unresolved local review results (such as links escaping the repository), rather than treating them as advisory. The catalog validator retains the project-specific section/contents order and matrix checks. External GitHub and website links must still be verified against their authoritative sources before PRs. These checks cannot independently prove upstream feature claims, live external link availability or hardware interoperability. For uncertain features, document the exact upstream claim and its limitations instead of guessing.

A separate weekly or manually triggered Linkguard audit checks external URLs and permanent redirects. This audit is not a PR or push merge gate: rate limits, geography, access restrictions, and temporary network failures require manual review before changing catalog entries. CI does not automatically rewrite links. Run it from GitHub Actions using this repository's catalog workflow.
