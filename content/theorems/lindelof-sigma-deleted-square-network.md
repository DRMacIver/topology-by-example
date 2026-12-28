---
name: Recovering a countable network from the deleted square
kind: implication
hypotheses: [t2, lindelof-sigma, lindelof-deleted-square]
conclusion: countable-network
status: lean
lean: TopologyByExample.LindelofSigma.network_of_deleted_square
---
## Statement

A [Hausdorff](../properties/t2.md) [Lindelöf Σ-space](../properties/lindelof-sigma.md)
with a [Lindelöf deleted square](../properties/lindelof-deleted-square.md) has a [countable network](../properties/countable-network.md).

## Proof

Take a [countable family separating points](lindelof-deleted-square-separating.md).
Use it in the [network construction](lindelof-sigma-separating-family.md)
for Lindelöf Σ-spaces. The resulting network is countable because a
countable family has only countably many finite subfamilies. $\blacksquare$
