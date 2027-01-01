#!/usr/bin/env bash
# Linkguard owns Markdown parsing; enforce the catalog's strict local-link policy on its JSON results.
set -euo pipefail
cd "$(dirname "$0")/.."
uvx --from git+https://github.com/Aws-Abdulsattar/Linkguard.git@186aacc69d4b56a110a4d4bb262f95f561b9e559 \
  linkguard --internal-only --fail-on-empty --json . | python3 -c '
import json, sys
from collections import Counter
report = json.load(sys.stdin)
counts = Counter(item["status"] for item in report["results"])
print("Linkguard: {} Markdown files; ".format(report["files_scanned"]) +
      ", ".join(f"{n} {status}" for status, n in sorted(counts.items())))
issues = [item for item in report["results"] if item["status"] not in {"ok", "skipped"}]
for item in issues:
    print("{file}:{line}: {status}: {target}: {message}".format(**item))
if report.get("warning"):
    print(report["warning"])
sys.exit(1 if issues or not report["files_scanned"] or report.get("warning") else 0)
'
