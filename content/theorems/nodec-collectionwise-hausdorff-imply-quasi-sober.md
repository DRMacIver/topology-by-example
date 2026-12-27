---
name: 'Collectionwise Hausdorff nodec spaces are quasi-sober'
kind: implication
hypotheses: [collectionwise-hausdorff, nodec]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.NodecSpace.quasiSober_of_collectionwiseHausdorff
---
## Statement

A [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[nodec](../properties/nodec.md) space is
[quasi-sober](../properties/quasi-sober.md).

## Proof

Any two distinct closed points form a closed discrete set since
each lies in the open complement of the other. Collectionwise
Hausdorffness gives disjoint open neighbourhoods, so the
[closed point criterion](nodec-separated-closed-points-imply-quasi-sober.md)
applies. $\blacksquare$
