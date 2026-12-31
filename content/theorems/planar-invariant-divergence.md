---
name: 'Uniform divergence on invariant subcontinua for continuous maps'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.invariant_divergence
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and $f:K\to K$
a continuous fixed-point-free map.

For each $M\in\mathbb R$ there is $\varepsilon>0$ such that for all
$0<\delta\le\varepsilon$ and every nonempty subcontinuum
$S\subseteq K$ with $f(S)\subseteq S$,
$$
 |U_\delta(S)\setminus S|\ge M\delta.
$$
Also every bounded open $V$ with $S\subseteq V$ and
$\partial V\subseteq U_\delta(S)$ satisfies
$\mathcal H^1(\partial V)\ge M$. Here $U_\delta(S)$ is the open
$\delta$-neighbourhood of $S$, $|B|$ denotes planar area and
$\mathcal H^1$ denotes one-dimensional Hausdorff measure.

## Proof

Take [displacement data](planar-displacement-scale.md) for $f$
and then $c,R>0$ from the
[uniform bounds per scale](planar-invariant-scales.md).
Choose $n\ge1$ with $cn\ge M$. The
[backwards construction using uniform continuity](planar-area-divergence.md)
gives a controlled sequence $(r_i)$ on $K$ with $r_i\le R$ for
$i<n$. Put $\varepsilon=r_0$. This sequence is controlled on
every $S$, and $U_\delta(S)\subseteq U_{r_0}(S)$. The uniform
bounds now give both inequalities. $\blacksquare$
