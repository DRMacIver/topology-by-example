---
name: 'A divergent series criterion for distance errors'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_of_divergent_series
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. Let $f:K\to K$,
and take $r_i,e_i>0$ with $3r_{i+1}\le r_i$ for $i\ge0$.
Suppose for all sufficiently large $i$ that
$$
 |x-y|<r_i\quad\Longrightarrow\quad
 |f(x)-f(y)|\le |x-y|+e_i
 \qquad(x,y\in K).
$$
If
$$
 \sum_{i\ge0}\frac{r_i^2}{e_i}=\infty,
$$
then $f$ has a fixed point.

## Proof

The radii have finite sum. Therefore $e_i<r_i$ for infinitely
many $i$, or else the displayed series would converge by
comparison. At these indices the images of all pairs at
distance below $r_i$ are within $2r_i$. Hence $f$ is uniformly
continuous.

If there were no fixed point, connectedness of the complement
would give [displacement data](planar-displacement-scale.md).
The [summability obstruction](planar-summable-excess.md)
would then contradict the divergent series. $\blacksquare$
