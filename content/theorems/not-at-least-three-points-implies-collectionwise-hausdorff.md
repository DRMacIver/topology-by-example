---
name: 'Spaces with at most two points are collectionwise Hausdorff'
kind: implication
hypotheses: [~at-least-three-points]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.of_small
---
## Statement

Spaces with at most two points are collectionwise Hausdorff.

## Proof

If a closed discrete subspace has at most one point, take the whole
space as the neighbourhood of each of its points. Otherwise the
subspace is the whole space and the open singletons suffice. $\blacksquare$
