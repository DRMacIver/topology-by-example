---
name: 'Collectionwise Hausdorff nodec spaces are metacompact'
kind: implication
hypotheses: [collectionwise-hausdorff, nodec]
conclusion: metacompact
status: lean
lean: TopologyByExample.NodecSpace.metacompact
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[nodec](../properties/nodec.md) space is [metacompact](../properties/metacompact.md).

## Proof

An arbitrary open cover admits an open refinement consisting of
[two families, each pairwise disjoint](collectionwise-hausdorff-nodec-open-covers.md).
Each point belongs to at most two members of this refinement,
so it is point-finite. $\blacksquare$
