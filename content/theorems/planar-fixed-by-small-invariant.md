---
name: 'A Lipschitz fixed point criterion with varying invariant subcontinua'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_of_small_invariant
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and $f:K\to K$
a Lipschitz map. Suppose that for each $c,\varepsilon>0$ there are
$0<\delta\le\varepsilon$ and a nonempty subcontinuum $S\subseteq K$
with $f(S)\subseteq S$ such that
$$
 |U_\delta(S)\setminus S|<c\delta\log(1/\delta).
$$
Here $U_\delta(S)$ is the open $\delta$-neighbourhood of $S$ and
$|B|$ denotes planar area. Then $f$ has a fixed point.

## Proof

The [uniform logarithmic lower bound](planar-invariant-logarithmic.md)
for a fixed-point-free Lipschitz map would give $c,\varepsilon>0$
excluding the stated inequality for every choice of $\delta$ and $S$.
$\blacksquare$
