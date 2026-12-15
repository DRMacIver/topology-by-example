---
name: 'Collectionwise Hausdorff $T_1$ spaces are Hausdorff'
kind: implication
hypotheses: [collectionwise-hausdorff, t1]
conclusion: t2
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.t2
---
## Statement

Collectionwise Hausdorff $T_1$ spaces are Hausdorff.

## Proof

Any two distinct closed points $x,y$ form a closed discrete pair.
Indeed, the complement of each singleton isolates the other point
in the pair. Thus [collectionwise Hausdorffness](../properties/collectionwise-hausdorff.md)
gives $x$ and $y$ disjoint open neighbourhoods. In a $T_1$ space this
works for every distinct pair. $\blacksquare$
