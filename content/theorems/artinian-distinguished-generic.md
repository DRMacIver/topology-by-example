---
name: Two closed points in dimension one with a generic point
kind: general
concerns:
  properties: [artinian, has-generic-point, dim-at-most-one, collectionwise-hausdorff,
    has-closed-point, has-cut-point]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.distinguished_of_generic
---
## Statement

Suppose $X$ is [Artinian](../properties/artinian.md) with a
[generic point](../properties/has-generic-point.md) and
[dimension at most one](../properties/dim-at-most-one.md).
If $X$ fails [collectionwise Hausdorffness](../properties/collectionwise-hausdorff.md),
then it has a [distinguished closed point](artinian-distinguished-quotient.md).
If it also has a [cut point](../properties/has-cut-point.md), some
cut point is nonclosed.

## Proof

Every point of a closed discrete set is closed, so failure of
collectionwise Hausdorffness requires at least two distinct closed
points. If there were three, their singletons would be three disjoint
closed sets meeting the closure of the generic point. This violates
the [dimension bound](dimension-closed-point-closure-bound.md).
Thus either of the two closed points is distinguished.

Deleting any other point than the generic point leaves a connected
space, since every remaining point is a specialisation of the generic
point. The generic point itself cannot be closed, as its closure
contains both closed points. $\blacksquare$
