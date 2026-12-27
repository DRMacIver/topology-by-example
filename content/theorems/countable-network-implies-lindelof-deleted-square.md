---
name: A countable network gives a Lindelöf deleted square
kind: implication
hypotheses: [countable-network]
conclusion: lindelof-deleted-square
status: lean
lean: TopologyByExample.LindelofDeletedSquare.of_countableNetwork
---
## Statement

Every space with a [countable network](../properties/countable-network.md)
has a [Lindelöf deleted square](../properties/lindelof-deleted-square.md).

## Proof

Pairwise products of network members give a countable network
for the square. Intersecting with the deleted square gives it a countable
network as well. In any open cover of this subspace, select one covering
set for each network member lying in some covering set. These choices
give a countable subcover. $\blacksquare$
