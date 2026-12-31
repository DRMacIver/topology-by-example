---
name: Compact subsets meet only finitely many rows
order: 1
status: lean
lean: TopologyByExample.RowwiseCofinite.compact_iff
---
## Statement

A subset of the grid is compact if and only if the indices of the
rows it meets are bounded.

## Proof

Compactness of a subset is unchanged on passing from the grid to the
ambient space with the generic point. Apply the
[compactness criterion there](../../generic-rows/results/compact-sets.md).
$\blacksquare$
