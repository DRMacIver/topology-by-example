---
name: 'Finite star selections in collectionwise Hausdorff spaces'
kind: implication
hypotheses: [collectionwise-hausdorff, strongly-star-compact]
conclusion: limit-point-compact
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.limitPointCompact
---
## Statement

A [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[strongly star-compact](../properties/strongly-star-compact.md)
space is [limit point compact](../properties/limit-point-compact.md).

## Proof

Expand a closed discrete subset to a family of pairwise disjoint
open neighbourhoods, one for each point. A
[finite set meets all these neighbourhoods](point-star-neighbourhoods-of-closed-discrete-sets.md).
By disjointness there are only finitely many, so the closed discrete
subset is finite. $\blacksquare$
