---
name: 'Collectionwise Hausdorff nodec spaces have dimension at most one'
kind: implication
hypotheses: [collectionwise-hausdorff, nodec]
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.NodecSpace.dimAtMostOne_of_collectionwiseHausdorff
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[nodec](../properties/nodec.md) space has
[covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

For a finite open cover $(U_i)$ take the
[two families](collectionwise-hausdorff-nodec-open-covers.md)
$(V_i)$ and $(W_i)$ with $V_i\cup W_i\subseteq U_i$. The sets
$V_i\cup W_i$ form an open shrinking. Each point lies in at most
one member of each family, so the shrinking has order at most two. $\blacksquare$
