---
name: The covering dimension is exactly one
status: lean
lean: TopologyByExample.ColourGraph.dimension
order: 70
---
## Statement

The dense colour graph has [covering dimension](../../../glossary/topological-dimension.md) one.

## Proof

The [upper bound](../dim-at-most-one.md) comes from the partition
by rational and irrational colours. Covering dimension at most zero
would give [ultranormality](../../../theorems/ultranormal-iff-covering-dimension-zero.md).
The [two endpoint fibres](endpoint-fibres.md) are disjoint closed
sets with no clopen separator, ruling this out. $\blacksquare$
