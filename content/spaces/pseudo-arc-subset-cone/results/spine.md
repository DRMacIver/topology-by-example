---
name: Pseudo-instability without homotopic instability
status: lean
lean: TopologyByExample.PseudoArcSubsetCone.Bare.spine_contrast
order: 2
---
## Statement

Each point of the spine at height $s$ with $0<s<1$ is
[pseudo-unstable](../../../theorems/pseudo-unstable-point-criterion.md)
and fails to be [homotopically unstable](../../../theorems/unstable-point-localization.md).

## Proof

A [single pseudo-deformation](../../../theorems/weighted-subset-cone-insertion.md)
misses the spine below the apex at every parameter except the initial
one. Yet [small homotopies must hit this point](../../../theorems/weighted-subset-cone-homotopy.md)
at their final time, since the
[pseudo-arc has only constant paths](../../pseudo-arc/totally-path-disconnected.md).
$\blacksquare$
