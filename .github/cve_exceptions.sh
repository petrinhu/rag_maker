#!/usr/bin/env bash
# Known vulnerabilities accepted until a date. Prints the pip-audit flags of the ones still valid;
# after the date the flag disappears and the audit fails again, with nobody having to remember.
# Read by scripts/preci.sh and by the `cve` job of the CI.
set -euo pipefail

today=$(date -u +%F)
accept_until() { # last valid day (UTC), vulnerability
  if [[ ! "$today" > "$1" ]]; then echo "--ignore-vuln $2"; fi
}

# Decided on 2026-12-28. All three leave with the torch upgrade (F12.38), which needs a GPU check.
# torch 2.11.0, low, local: memory corruption in torch.jit.script, which this project never calls.
accept_until 2027-03-31 CVE-2025-3000
# setuptools 81.0.0, moderate: a file excluded in MANIFEST.in can enter an sdist built on macOS.
# This project builds with hatchling. torch 2.11 requires setuptools<82; the fix is in 83.0.0.
accept_until 2027-03-31 PYSEC-2026-3447
# setuptools 81.0.0, low: legacy wheel installation on Windows can write outside its folder.
# Nothing here installs wheels that way. The fix is in 84.1.0.
accept_until 2027-03-31 GHSA-xmj3-9gf7-h52w
