---
name: A countable network from compact point closures with few indistinguishable points
kind: general
concerns:
  properties: [countable-extent, sigma-locally-finite-network, t0, compact, countable-network]
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_compact_closures
---
## Statement

Let $X$ have [countable extent](../properties/countable-extent.md) and a
[σ-locally finite network](../properties/sigma-locally-finite-network.md).
Suppose every singleton has [compact](../properties/compact.md) closure
and only countably many points have a distinct topologically
indistinguishable partner. Then $X$ has a
[countable network](../properties/countable-network.md).

## Proof

Let $D$ be the set of points with a distinct indistinguishable partner.
For $x\in X$, put $K=\overline{\{x\}}$. If $K$ misses $D$, then
$K$ is [T₀](../properties/t0.md), since any two distinct points of $K$
can be distinguished by an open set of $X$ and hence by its trace on $K$.
Being nonempty and compact, $K$ then
[has a closed point](compact-t0-nonempty-implies-has-closed-point.md).
This point is closed in $X$ as $K$ is closed in $X$.

Thus every singleton closure contains a closed point or meets $D$.
The [closed point criterion](countable-extent-network-closed-points.md)
gives a countable network. $\blacksquare$
