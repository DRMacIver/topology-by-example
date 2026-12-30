---
name: 'A linear neighbourhood area bound implies the fixed-point property'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.property_of_linear_area
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement, and let $U_\delta$
be the open $\delta$-neighbourhood of $K$. Suppose that for some
$M$ and arbitrarily small $\delta>0$ the planar area satisfies
$$
 |U_\delta\setminus K|\le M\delta.
$$
Then $K$ has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

A continuous fixed-point-free self-map would force
[the quotient to diverge](planar-area-divergence.md), so that
$|U_\delta\setminus K|/\delta>M$ for all sufficiently small
$\delta>0$. $\blacksquare$
