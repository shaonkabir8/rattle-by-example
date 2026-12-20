#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

echo "=== Unit tests (no proofs) ==="
rattle build --unproved --crate-name clamp_bin --output build/clamp_bin
echo "Tests pass."

echo
echo "=== Rattle proof ==="
if rattle build --crate-name clamp_bin --output build/clamp_bin_proved; then
  echo "Proof passed."
else
  echo "PROOF FAILED — this is the point."
  exit 1
fi
