---
name: 'Preserving distance thresholds in a plane metric with approximate midpoints'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_metric_plane
---
## Statement

Suppose the metric space $X$ is homeomorphic to the plane. Assume
each open ball is connected and $X$ has *approximate midpoints*,
meaning that whenever $d(x,y)<2r$ with $r>0$, the open $r$-balls
about $x$ and $y$ intersect.

Let $K$ be a nonempty [continuum](../properties/continuum-space.md)
in $X$ with [connected](../properties/connected.md) complement. If
$f:K\to K$ preserves arbitrarily small strict distance thresholds,
then $f$ has a fixed point. Here preservation of a threshold $s>0$
means that $d(x,y)<s$ implies $d(f(x),f(y))<s$ for all $x,y\in K$.

## Proof

Preservation of arbitrarily small thresholds gives uniform continuity.
Fix a homeomorphism $e:X\to\mathbb C$ and transport the map to
$e(K)$, which is still a nonseparating plane continuum.

Fix $R>0$. There is $\varepsilon>0$ such that for $x\in K$ and
$y\in X$ with $d(x,y)<\varepsilon$ one has $|e(x)-e(y)|<R$.
Otherwise take pairs violating this implication with distances tending
to zero. A subsequence of the first coordinates converges in $K$,
and the second coordinates then converge to the same point,
contradicting continuity of $e$.

Choose a preserved threshold $s\le\varepsilon$. The images under
$e$ of the $s/2$-balls about points of $K$ are connected open
neighbourhoods contained in the corresponding Euclidean $R$-balls.
An overlap implies the two original centres have distance less than
$s$. The mapped centres likewise have distance less than $s$, so
their $s/2$-balls overlap by the approximate midpoint assumption.
The [connected neighbourhood criterion](planar-connected-overlaps.md)
gives a fixed point of the transported map and hence of $f$.
$\blacksquare$

In particular this applies to nonexpansive maps in any *geodesic*
metric on the plane, meaning that each pair of points can be
joined by an isometric image of a real interval. A geodesic
from a ball centre to a point of the ball stays inside the ball,
and a geodesic segment has a midpoint.
A nonexpansive map preserves every strict threshold.
