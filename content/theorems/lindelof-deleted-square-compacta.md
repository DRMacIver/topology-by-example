---
name: Metrizable compact subspaces from the deleted square
kind: general
concerns: {properties: [t2, lindelof-deleted-square, compact, metrizable]}
status: lean
lean: TopologyByExample.LindelofDeletedSquare.metrizable_compact
---
## Statement

If a [Hausdorff](../properties/t2.md) space has a [Lindelöf deleted square](../properties/lindelof-deleted-square.md), each of its
[compact](../properties/compact.md) subspaces is [metrizable](../properties/metrizable.md).

## Proof

The compact subspace is closed, so
[its deleted square is Lindelöf](lindelof-deleted-square-closed-embeddings.md).
It is a Lindelöf Σ-space, using the whole subspace as the sole
member of both the compact cover and the refining family. It therefore
has a [countable network](lindelof-sigma-deleted-square-network.md),
hence a [countable base](compact-hausdorff-countable-network-second-countable.md).
Now apply [metrization](regular-t2-second-countable-implies-metrizable.md). $\blacksquare$
