---
name: Covering dimension exactly one
status: lean
lean: TopologyByExample.ProjectiveTree.dimension
order: 70
---
## Statement

The [covering dimension](../../../properties/dim-at-most-one.md) is
exactly one, that is, at most one and not zero.

## Proof

The dimension is [at most one](../dim-at-most-one.md).
Covering dimension zero would imply
[ultranormality](../../../theorems/ultranormal-iff-covering-dimension-zero.md),
hence [strong zero-dimensionality](../../../theorems/ultranormal-implies-strongly-zero-dimensional.md).
But the fibres of $q$ over $0$ and $1$ are [disjoint zero sets with no
clopen separator](endpoint-fibres.md). $\blacksquare$
