---
name: A fixed closed point in the presence of a generic point
kind: implication
hypotheses: [has-generic-point, has-closed-point, collectionwise-hausdorff]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.HasGenericPoint.hfpp
---
## Statement

A [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
space with both a [generic point](../properties/has-generic-point.md)
and a [closed point](../properties/has-closed-point.md) has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Two distinct closed points would form a closed discrete pair,
so they could be separated by disjoint open neighbourhoods.
But both neighbourhoods contain the generic point.
Thus there is a unique closed point, fixed by every homeomorphism.
$\blacksquare$
