---
name: A homeomorphism of infinite order fixing the base of a cone
kind: general
concerns: {properties: [compact, t2, torsion-homeomorphism-group]}
status: lean
lean: TopologyByExample.ConeSquare.ConeMap.radial_motion
---
## Statement

The cone on any nonempty [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space $K$ has a homeomorphism of
infinite order fixing its vertex and its base pointwise. In particular its
[homeomorphism group is not torsion](../properties/torsion-homeomorphism-group.md).

## Proof

In $CK=([0,1]\times K)/(\{0\}\times K)$ put $e([t,k])=[t^2,k]$.
Squaring and taking the square root are continuous inverse maps on
the interval preserving zero, so they induce continuous inverse maps
on the quotient. Both preserve height one pointwise. A positive
iterate of $e$ takes every point at height $1/2$ to a point of height
at most $1/4$. $\blacksquare$
