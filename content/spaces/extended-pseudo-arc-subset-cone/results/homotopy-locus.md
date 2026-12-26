---
name: Homotopically unstable points
status: lean
lean: TopologyByExample.PseudoArcSubsetCone.Extended.homotopyLocus
order: 3
---
## Statement

For each support $K$ occurring below the apex, the points supported on
$K$ together with the apex form a ray. The
[homotopically unstable points](../../../theorems/unstable-point-localization.md)
are exactly the points at the least admissible height of each such ray.

## Proof

The [pseudo-arc](../../pseudo-arc/index.md) is a nondegenerate metric
continuum with [only constant paths](../../pseudo-arc/totally-path-disconnected.md).
Apply the [lower endpoint criterion](../../../theorems/weighted-subset-cone-endpoints.md)
with $m=-1$. $\blacksquare$
