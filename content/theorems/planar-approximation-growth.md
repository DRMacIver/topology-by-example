---
name: 'A logarithmic lower bound for approximations to a plane frontier'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.log_approximation
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. Suppose $K$
admits a Lipschitz self-map with no fixed point.

There are $c,\varepsilon>0$ such that for $0<\delta\le\varepsilon$,
if $S_1,\ldots,S_n$ are compact connected sets of finite
one-dimensional Hausdorff measure $\ell$ whose open
$\delta$-neighbourhoods cover $\partial K$, then
$$
 \sum_i\max\{\delta,\ell(S_i)\}\ge c\log(1/\delta).
$$
Empty sets are allowed. The approximating sets need not lie near $K$.

## Proof

Write $U_\delta$ for the open $\delta$-neighbourhood of $K$.
The [logarithmic area bound](planar-logarithmic-area.md) gives
$b>0$ such that for all sufficiently small $\delta>0$,
$$
 b\delta\log(1/\delta)\le |U_\delta\setminus K|.
$$
By the [area estimate for approximations](planar-approximation-area.md)
the right hand side is at most
$16\pi\delta\sum_i\max\{\delta,\ell(S_i)\}$.
Divide by $16\pi\delta$ and take $c=b/(16\pi)$. $\blacksquare$
