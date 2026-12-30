---
name: 'Any two distinct points of a compact fan can be joined by an injective path'
kind: general
concerns:
  properties: [injectively-path-connected]
status: lean
lean: TopologyByExample.MediumCluster5MainClosures.injectivelyPathConnectedSpace_onePoint_prod_Ioc
---
## Statement

The [compact fan](compact-fan-quotient.md) over any space $X$ is
[injectively path connected](../properties/injectively-path-connected.md).

## Proof

Each ray runs from the apex to its endpoint at height $1$. The
parametrisation by height is continuous even at zero, since every
compact subset of the cylinder has heights bounded away from zero.

On one ray, join the points by the appropriate subinterval. For points
on different rays, follow the first ray down to the apex and then the
second one up. These two segments meet only at the apex, so the
concatenation is injective. $\blacksquare$
