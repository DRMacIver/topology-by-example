---
name: 'Double logarithmic growth on all invariant subcontinua'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.invariant_holder
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and $f:K\to K$
a fixed-point-free map satisfying
$$
 |f(x)-f(y)|\le C|x-y|^p \qquad(x,y\in K)
$$
for some $C\ge0$ and $p>0$. There are $c,\varepsilon>0$ such that
for every $0<\delta\le\varepsilon$ and every nonempty subcontinuum
$S$ of $K$ with $f(S)\subseteq S$,
$$
 |U_\delta(S)\setminus S|\ge c\delta\log\log(1/\delta).
$$
For the same constants every bounded open set $V$ with
$S\subseteq V$ and $\partial V\subseteq U_\delta(S)$ satisfies
$$
 \mathcal H^1(\partial V)\ge c\log\log(1/\delta).
$$
Here $U_\delta(S)$ is the open $\delta$-neighbourhood of $S$,
$|B|$ denotes planar area and $\mathcal H^1$ denotes one-dimensional
Hausdorff measure.

## Proof

Take [displacement data](planar-displacement-scale.md) for $f$ and
let $R$ be the upper scale bound in the
[uniform estimates](planar-invariant-scales.md). The
[Hölder scale construction](planar-holder-growth.md) on $K$ gives
a controlled sequence starting at or above $\delta$ with at least
a fixed positive multiple of $\log\log(1/\delta)$ terms at most
$R$, for all sufficiently small $\delta>0$. This sequence is
controlled on every $S$. Apply the uniform estimates, using the
inclusion $U_\delta(S)\subseteq U_{r_0}(S)$ for the first term
$r_0$. $\blacksquare$
