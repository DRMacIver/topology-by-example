---
name: Invariant summands distinguished by closed points
kind: general
concerns: {properties: [van-douwen-d-space, has-closed-point]}
status: lean
lean: TopologyByExample.HomeoGroups.sum_invariant_of_closed_points
---
## Statement

If $X$ has no [closed points](../properties/has-closed-point.md)
and $Y$ is a [D-space](../properties/van-douwen-d-space.md), every
homeomorphism of $X\sqcup Y$ preserves both summands.

## Proof

For a homeomorphism $f$ the set $Y\cap f^{-1}(X)$ is closed in
$Y$. If nonempty, it contains a point [closed in
$Y$](d-space-closed-subset-point.md), hence closed in the sum.
Its image would be closed in $X$. Thus $f(Y)\subseteq Y$,
and applying the same argument to $f^{-1}$ gives equality.
$\blacksquare$
