---
name: Every point except the apex is pseudo-unstable
status: lean
lean: TopologyByExample.PseudoArcSubsetCone.Bare.pseudoLocus
order: 1
---
## Statement

The [pseudo-unstable](../../../theorems/pseudo-unstable-point-criterion.md)
points are exactly the points of height less than one.

## Proof

The [pseudo-arc](../../pseudo-arc/index.md) is a nondegenerate
compact connected metric space. The
[insertion argument](../../../theorems/weighted-subset-cone-below.md)
therefore gives pseudo-instability at every point below the apex.

Since [all paths in the pseudo-arc are constant](../../pseudo-arc/totally-path-disconnected.md),
the apex is hit by
[all sufficiently small perturbations](../../../theorems/weighted-subset-cone-apex.md)
of the identity. This excludes pseudo-instability there by the
[small connected family criterion](../../../theorems/pseudo-unstable-point-criterion.md).
$\blacksquare$

The locus is open by continuity of height, so in particular it is a
$G_\delta$ set.
