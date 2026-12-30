---
name: 'Local contractions over finite orbit segments force a fixed point'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property, locally-connected]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_of_orbit_products
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and let
$f:K\to K$ be continuous. Suppose that for each $x\in K$ at least one of the
following holds.

- Some $f^n(x)$ has arbitrarily small connected neighbourhoods in $K$.
- There are $m\ge1$ and relative neighbourhoods $V_i$ of $f^i(x)$
  for $0\le i<m$ such that $f|_{V_i}$ is $L_i$-Lipschitz and
  $\prod_{i<m}L_i<1$.

Then $f$ has a fixed point. Both the length and the bounds can
depend on the starting point.

## Proof

A fixed-point-free map would have an
[orbit violating both alternatives](planar-orbit-products.md).
$\blacksquare$
