#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

echo "=== Unit tests (no proofs) ==="
rattle build --unproved --crate-name bounds_check --output build/bounds_check
echo "Tests pass."

echo
echo "=== Rattle proof ==="
if rattle build --crate-name bounds_check --output build/bounds_check_proved; then
  echo "Proof passed."
else
  echo "PROOF FAILED — this is the point."
  exit 1
fi
