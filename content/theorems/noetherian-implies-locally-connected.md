---
name: Every Noetherian space is locally connected
kind: implication
hypotheses: [noetherian]
conclusion: locally-connected
status: lean
lean: TopologyByExample.SizeTwoGapResolutions.locallyConnectedSpace_of_noetherian
---
## Statement

Every [Noetherian](../properties/noetherian.md) space is [locally connected](../properties/locally-connected.md).

## Proof

Every open subspace $U$ of a Noetherian space is Noetherian and therefore has finitely many irreducible components, each of which is closed and connected. The complement in $U$ of a connected component $K$ of $U$ is the union of the irreducible components disjoint from $K$, hence closed in $U$; thus $K$ is open in $U$ and in $X$. $\blacksquare$
