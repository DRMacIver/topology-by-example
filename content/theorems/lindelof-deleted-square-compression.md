---
name: A separable metrizable compression from the deleted square
kind: implication
hypotheses: [functionally-hausdorff, lindelof-deleted-square]
conclusion: separable-compression
status: lean
lean: TopologyByExample.LindelofDeletedSquare.compression
---
## Statement

A [functionally Hausdorff](../properties/functionally-hausdorff.md)
space with a [Lindelöf deleted square](../properties/lindelof-deleted-square.md) has a
[separable metrizable compression](../properties/separable-compression.md).

## Proof

Use the [countably many separating real functions](lindelof-deleted-square-real-separating.md)
as coordinates of a continuous injection into a countable product of
real lines. The topology induced by this map is coarser than the given
one, metrizable and second countable, hence separable. $\blacksquare$
