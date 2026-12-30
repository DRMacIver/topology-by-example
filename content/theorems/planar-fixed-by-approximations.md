---
name: 'Fixed points from approximations to a plane frontier'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_of_approximation
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. Suppose that for
every $c,\varepsilon>0$ there are $0<\delta\le\varepsilon$ and
finitely many compact [connected](../properties/connected.md) sets
$S_i$ of finite one-dimensional Hausdorff measure $\ell$ such that
their open $\delta$-neighbourhoods cover $\partial K$ and
$$
 \sum_i\max\{\delta,\ell(S_i)\}<c\log(1/\delta).
$$
Empty sets are allowed. Then every Lipschitz self-map of $K$ has
a fixed point.

## Proof

A fixed-point-free Lipschitz self-map gives constants $c,\varepsilon>0$
for which the [lower bound on approximations](planar-approximation-growth.md)
rules out the stated inequality. $\blacksquare$
