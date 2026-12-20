---
name: Density of dispersion sets along injective paths
kind: general
concerns:
  properties: [injectively-path-connected, has-countable-dispersion-set, nondegenerate]
status: lean
lean: TopologyByExample.InjectivelyPathConnectedSpace.dense_of_dispersion
---
## Statement

In an [injectively path connected](../properties/injectively-path-connected.md)
space $X$ with at least two points, every set $D$ whose complement
is totally disconnected is dense.

## Proof

Let $x$ belong to a nonempty open set $U$. Take an injective path
from $x$ to a different point. Its inverse image of $U$ contains
a nondegenerate initial interval. The image of this interval is a
connected subset of $U$ with more than one point. It cannot lie in
$X\setminus D$, so $U$ meets $D$. $\blacksquare$
