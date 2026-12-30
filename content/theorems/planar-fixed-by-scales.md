---
name: 'Preservation of strict distance thresholds forces a fixed point'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_of_scales
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and let
$f:K\to K$. Suppose there are arbitrarily small $d>0$ such that
$$
 |x-y|<d\quad\Longrightarrow\quad |f(x)-f(y)|<d
 \qquad(x,y\in K).
$$
Then $f$ has a fixed point.

## Proof

Given $\varepsilon>0$, take such a $d\le\varepsilon$. This gives
uniform continuity of $f$. Use the constant radius $r(x)=d/2$
in the [overlap criterion](planar-fixed-by-overlaps.md).
$\blacksquare$

In particular, nonexpansiveness on all pairs within some fixed
positive distance preserves all sufficiently small thresholds.
For a continuous map one can even restrict this assumption to
[certain failures of local connectedness](planar-fixed-near-singularities.md).
