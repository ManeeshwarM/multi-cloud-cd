#!/bin/bash
# trivy-scan.sh - Run Trivy security scan and fail on critical CVEs

set -euo pipefail

IMAGE=$1
REPORT_DIR=${2:-./reports}
mkdir -p "$REPORT_DIR"

echo "Scanning image: $IMAGE"

# Full vulnerability scan
trivy image \
  --exit-code 0 \
  --severity HIGH,CRITICAL \
  --format json \
  --output "$REPORT_DIR/trivy-vuln.json" \
  "$IMAGE"

# Fail on CRITICAL
trivy image \
  --exit-code 1 \
  --severity CRITICAL \
  --no-progress \
  "$IMAGE"

# Config/IaC scan
trivy config \
  --severity HIGH,CRITICAL \
  --format json \
  --output "$REPORT_DIR/trivy-config.json" \
  .

# SBOM generation
trivy image \
  --format cyclonedx \
  --output "$REPORT_DIR/sbom.json" \
  "$IMAGE"

echo "Scan complete. Reports saved to $REPORT_DIR"
