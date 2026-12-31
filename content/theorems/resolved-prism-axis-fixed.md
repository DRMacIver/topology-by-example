---
name: 'A connected midpoint axis with the fixed-point property'
kind: general
concerns:
  properties: [connected, fixed-point-property, strongly-choquet, submetrizable, has-cut-point, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.LuzinResolution.Axis.properties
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

The [cut points](../glossary/cut-and-dispersion-points.md) are exactly
the points $p_t$ with $-1<t<1$. The axis
[has a countable dispersion set](../properties/has-countable-dispersion-set.md).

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

Deleting $p_{-1}$ or $p_1$ leaves the part of the axis over a half-open
interval, which is connected. Deleting $p_t$ with $-1<t<1$ leaves two
disjoint nonempty relatively open sets, one on each side. Finally, the
points at rational positions form a countable set. Every connected set
with two distinct positions projects onto a set containing the interval
between them, so it contains a point at a rational position.
$\blacksquare$
