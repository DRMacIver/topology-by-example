---
name: Adding the interval changes pseudo-instability at positive heights
status: lean
lean: TopologyByExample.PseudoArcSubsetCone.contrast
order: 4
---
## Statement

The open parts of positive height in the
[original cone](../../pseudo-arc-subset-cone/index.md) and in the
extended cone are homeomorphic by matching coordinates. At each height
$s$ with $0<s<1$, the homeomorphism takes a
[pseudo-unstable](../../../theorems/pseudo-unstable-point-criterion.md)
point of the original spine to a point of the extended spine that
is not pseudo-unstable.

## Proof

The interval is attached at height zero, so the common part of strictly
positive height is open in each space. At the stated heights the spine
points are [pseudo-unstable in the original cone](../../pseudo-arc-subset-cone/results/spine.md),
while [only the lower endpoint is pseudo-unstable on the extended spine](spine.md).
$\blacksquare$
