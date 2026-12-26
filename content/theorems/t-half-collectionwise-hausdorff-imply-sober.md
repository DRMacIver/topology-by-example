---
name: 'Collectionwise Hausdorff $T_{1/2}$ spaces are sober'
kind: implication
hypotheses: [t-half, collectionwise-hausdorff]
conclusion: sober
status: lean
lean: TopologyByExample.THalfSpace.sober_of_collectionwiseHausdorff
---
## Statement

A [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_{1/2}$](../properties/t-half.md) space is
[sober](../properties/sober.md).

## Proof

Two distinct closed points form a closed discrete pair, since each
lies in the open complement of the other. They have disjoint open
neighbourhoods by collectionwise Hausdorffness, so the
[closed point criterion](t-half-separated-closed-points-imply-sober.md)
applies. $\blacksquare$
