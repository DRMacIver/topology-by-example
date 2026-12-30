---
name: Covering dimension exactly one
status: lean
lean: TopologyByExample.ProjectiveTree.dimension
order: 70
---
## Statement

The covering dimension is exactly one.

## Proof

The [upper bound](../dim-at-most-one.md) follows from the
two colour pieces. Covering dimension zero would imply
[ultranormality](../../../theorems/ultranormal-iff-covering-dimension-zero.md),
hence [strong zero-dimensionality](../../../theorems/ultranormal-implies-strongly-zero-dimensional.md).
This contradicts the inseparability of the two endpoint fibres. $\blacksquare$
