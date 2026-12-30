---
name: 'Logarithmic growth on all invariant subcontinua'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.invariant_logarithmic
---
## Statement

Suppose $K$ is a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and $f:K\to K$
is Lipschitz without fixed points.

There are $c,\varepsilon>0$ such that for every
$0<\delta\le\varepsilon$ and every nonempty subcontinuum $S$ of $K$
with $f(S)\subseteq S$,
$$
 |U_\delta(S)\setminus S|\ge c\delta\log(1/\delta).
$$
Also every bounded open set $V$ with $S\subseteq V$ and
$\partial V\subseteq U_\delta(S)$ satisfies
$$
 \mathcal H^1(\partial V)\ge c\log(1/\delta).
$$
Here $U_\delta(S)$ is the open $\delta$-neighbourhood of $S$,
$|B|$ denotes planar area and $\mathcal H^1$ denotes one-dimensional
Hausdorff measure.

## Proof

Take [displacement data](planar-displacement-scale.md) for $f$
and then $b,R>0$ from the
[uniform bounds over invariant subcontinua](planar-invariant-scales.md).
If $L$ is a Lipschitz constant for $f$, put $q=\max(2,4L)$.
The sequence $r_i=q^i\delta$ is controlled on $K$, hence also on
every $S$. By the [geometric progression estimate](planar-logarithmic-area.md),
for $\delta\le R^2$ it has at least
$\log(1/\delta)/(2\log q)$ terms at most $R$.
The uniform bounds for these terms give both inequalities with
$c=b/(2\log q)$ and $\varepsilon=R^2$. $\blacksquare$
