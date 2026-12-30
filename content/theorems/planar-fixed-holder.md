---
name: 'An area criterion for fixed points of Hölder maps'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_holder_subspace
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. Write $U_\delta$
for its open $\delta$-neighbourhood. Suppose that for every $c>0$
there are arbitrarily small $\delta>0$ for which
$$
 |U_\delta\setminus K|<c\delta\log\log(1/\delta),
$$
where $|S|$ denotes planar area. Every [Hölder self-map](planar-holder-growth.md)
of $K$ with positive exponent has a fixed point.

## Proof

Otherwise the [double logarithmic bound](planar-holder-growth.md)
would supply a positive $c$ for which this strict inequality fails
for all sufficiently small $\delta>0$. $\blacksquare$
