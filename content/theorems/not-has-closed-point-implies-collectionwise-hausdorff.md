---
name: 'Spaces without closed points are collectionwise Hausdorff'
kind: implication
hypotheses: [~has-closed-point]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.of_noClosedPoint
---
## Statement

Spaces without closed points are collectionwise Hausdorff.

## Proof

Every point of a closed discrete subspace is closed in that subspace,
hence in the ambient space. Thus the only closed discrete subspace is
empty and its empty family of neighbourhoods suffices. $\blacksquare$
