---
name: 'A divergent integral criterion for distance errors'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_of_integral
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. Let $f:K\to K$,
and let $E:(0,1]\to(0,\infty)$ be nondecreasing. Suppose
$$
 \int_0^1 \frac{t}{E(t)}\,dt=\infty.
$$
If some $0<\varepsilon\le1$ satisfies
$$
 0<|x-y|<\varepsilon\quad\Longrightarrow\quad
 |f(x)-f(y)|\le |x-y|+E(|x-y|)
 \qquad(x,y\in K),
$$
then $f$ has a fixed point.

## Proof

Set $r_i=3^{-i}$ and $e_i=E(r_i)$. By
[condensation](planar-error-condensation.md), the sum of
$r_i^2/e_i$ diverges. Whenever $r_i<\varepsilon$, the distance
error is bounded by $e_i$ on all pairs at distance less than
$r_i$, using monotonicity for distinct points and positivity
for equal points. The [series criterion](planar-fixed-by-error-series.md)
now applies. $\blacksquare$
