---
name: A countable network from relative compactness and a $G_\delta$-diagonal
kind: implication
hypotheses: [sigma-relatively-compact, t2, gdelta-diagonal]
conclusion: countable-network
status: lean
lean: TopologyByExample.CoverGames.SigmaRelative.network_of_diagonal
---
## Statement

A [σ-relatively compact](../properties/sigma-relatively-compact.md) [Hausdorff](../properties/t2.md) space with a
[$G_\delta$-diagonal](../properties/gdelta-diagonal.md)
has a [countable network](../properties/countable-network.md).

## Proof

The space is [productively Lindelöf](sigma-relatively-compact-implies-productively-lindelof.md),
so its square is Lindelöf. The [deleted square is Lindelöf](lindelof-square-gdelta-diagonal-deleted.md)
as well. Apply the [deleted square criterion](sigma-relatively-compact-deleted-square-network.md). $\blacksquare$
