---
name: Real charts from a path and homogeneity
kind: implication
hypotheses: [locally-orderable, unique-sequential-limits, homogeneous, ~totally-path-disconnected]
conclusion: locally-one-euclidean
status: lean
lean: TopologyByExample.OrderedRecognition.homogeneous
---
## Statement

If a [homogeneous](../properties/homogeneous.md),
[locally orderable](../properties/locally-orderable.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md)
contains a [nonconstant path](../properties/totally-path-disconnected.md),
then it is [locally $1$-Euclidean](../properties/locally-one-euclidean.md).

## Proof

As in the [fundamental group argument](locally-orderable-unique-sequential-limits-implies-abelian-fundamental-group.md),
the image of a nonconstant path is an arc or a circle. The interior of
an arc, or the whole of an embedded circle, is open in the ambient space.
Indeed a small subarc around an interior point in an ordered chart
extends to both sides of the point. This gives a real chart somewhere,
which homogeneity transports to every point. $\blacksquare$
