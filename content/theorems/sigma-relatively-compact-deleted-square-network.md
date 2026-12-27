---
name: A countable network from relative compactness and the deleted square
kind: implication
hypotheses: [sigma-relatively-compact, t2, lindelof-deleted-square]
conclusion: countable-network
status: lean
lean: TopologyByExample.CoverGames.SigmaRelative.network_of_deleted_square
---
## Statement

A [σ-relatively compact](../properties/sigma-relatively-compact.md) [Hausdorff](../properties/t2.md) space with a
[Lindelöf deleted square](../properties/lindelof-deleted-square.md)
has a [countable network](../properties/countable-network.md).

## Proof

There is a [countable family separating points by closures](lindelof-deleted-square-separating.md).
Apply the [network construction](sigma-relatively-compact-separating-family.md).
The network is countable because a countable family has only countably
many finite subfamilies. $\blacksquare$
