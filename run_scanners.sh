#!/usr/bin/env bash
# Scans ./cases with each installed scanner and saves JSON to ./results
# (results are kept OUTSIDE the scanned folder so scanners do not read their own output)
set -u
mkdir -p results

echo "== Versions =="
command -v checkov >/dev/null && checkov --version
command -v trivy   >/dev/null && trivy --version | head -1
command -v kics    >/dev/null && kics version

# Default settings on purpose: no --framework flag, so Checkov's secrets scanner also runs.
command -v checkov >/dev/null && checkov -d cases -o json > results/checkov.json 2> results/checkov.err
command -v trivy   >/dev/null && trivy config cases --format json --output results/trivy.json
# If KICS cannot find its queries, add: -q /path/to/kics/assets/queries
command -v kics    >/dev/null && kics scan -p cases -o results --report-formats json --no-progress
echo "Done. JSON files are in ./results"
