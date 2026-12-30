---
name: 'A connected midpoint axis with the fixed-point property'
kind: general
concerns:
  properties: [connected, fixed-point-property, strongly-choquet, submetrizable, has-cut-point, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.LuzinResolution.Axis.fixed
---
## Statement

Let $E\subseteq(-1,1)$ satisfy the
[Luzin condition](luzin-resolution-sites.md).
Write $A_E$ for the [midpoint axis](resolved-prism-midpoint-line.md),
consisting of the points $p_t$ above $(t,0,0)$ for $-1\le t\le 1$.
It is [connected](../properties/connected.md),
[strongly Choquet](../properties/strongly-choquet.md) and
[submetrizable](../properties/submetrizable.md), and has the
[fixed-point property](../properties/fixed-point-property.md).

The cut points are exactly the interior positions. The rational
positions form a countable dispersion set.

## Proof

The axis [over any interval is connected](resolved-prism-midpoint-line.md).
The projection $\tau(p_t)=t$ is a continuous bijection onto the usual
closed interval. This gives a coarser metric topology. The
[transversal theorem](fully-closed-choquet-transversals.md) applies to
the [fully closed projection](resolved-prism-fully-closed.md) of the
whole resolution, since $A_E$ meets fibres at most once and its
image is a compact segment.

For a continuous self-map $f$ the displacement
$p\mapsto\tau(p)-\tau(f(p))$ is continuous. It is nonpositive at
$p_{-1}$ and nonnegative at $p_1$. Connectedness gives a zero, which
is a fixed point by injectivity of $\tau$.

Deleting an endpoint leaves an interval. Deleting an interior point
leaves two nonempty relatively open rays. Every connected set with two
distinct positions projects onto a set containing an interval between
them, so meets the rational positions.
$\blacksquare$
