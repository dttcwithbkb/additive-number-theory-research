#!/bin/sh
# Check the preliminary lemmas with an existing offline Lean + Mathlib setup.
set -eu
cd "$(dirname "$0")/.."
mkdir -p cache
if [ -z "${LEAN_BIN:-}" ] && [ -x /workspace/math-env/lean-4.37.1-linux/bin/lean ]
then
    LEAN_BIN=/workspace/math-env/lean-4.37.1-linux/bin/lean
    export LEAN_PATH="$(printf '%s:' /workspace/math-env/lean/.lake/packages/*/.lake/build/lib/lean)"
fi
: "${LEAN_BIN:=lean}"
"$LEAN_BIN" --version
"$LEAN_BIN" formal/Segments.lean
cat formal/Segments.lean > cache/CheckSegments.lean
cat >> cache/CheckSegments.lean <<'LEAN'
#print axioms SegmentVolume.graph_iso
#print axioms SegmentVolume.constant_of_pair
#print axioms SegmentVolume.compressed_constant
#print axioms SegmentVolume.volumeLE_of_diameter
#print axioms SegmentVolume.width_sum
#print axioms SegmentVolume.conjectureTwo_of_widthBound
LEAN
"$LEAN_BIN" cache/CheckSegments.lean
