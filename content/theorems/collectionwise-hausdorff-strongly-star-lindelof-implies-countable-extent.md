---
name: 'Strong star-Lindelöfness bounds extent in collectionwise Hausdorff spaces'
kind: implication
hypotheses: [collectionwise-hausdorff, strongly-star-lindelof]
conclusion: countable-extent
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.countableExtent
---
## Statement

A [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
[strongly star-Lindelöf](../properties/strongly-star-lindelof.md)
space has [countable extent](../properties/countable-extent.md).

## Proof

Given a closed discrete set $D$, take pairwise disjoint open
neighbourhoods of its points. A [countable set meets all of them](point-star-neighbourhoods-of-closed-discrete-sets.md).
Disjointness forces $D$ to be countable. $\blacksquare$
