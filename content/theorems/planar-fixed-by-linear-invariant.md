---
name: 'A continuous map with small neighbourhood area on varying invariant subcontinua'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_of_linear_invariant
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and
$f:K\to K$ continuous. Suppose there is a constant $M$ such
that for arbitrarily small $\delta>0$ there is a nonempty
subcontinuum $S\subseteq K$ with $f(S)\subseteq S$ and
$$
 |U_\delta(S)\setminus S|\le M\delta.
$$
Here $U_\delta(S)$ is the open $\delta$-neighbourhood of $S$
and $|B|$ denotes planar area. Then $f$ has a fixed point.

## Proof

Otherwise the [uniform divergence theorem](planar-invariant-divergence.md)
with constant $M+1$ would give a lower bound of $(M+1)\delta$
on the area for every such $S$ at all sufficiently small $\delta$.
$\blacksquare$
