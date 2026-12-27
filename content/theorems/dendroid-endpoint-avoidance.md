---
name: Simultaneous avoidance of all endpoints in a dendroid
kind: general
concerns:
  properties: [compact, metrizable, arc-connected, contractible]
status: lean
lean: TopologyByExample.Dendroids.avoid_endpoints
---
## Statement

Let $X$ be a [dendroid](dendroid-endpoints-exist.md) with any
compatible metric and $\varepsilon>0$. There is a nullhomotopic
continuous map $r:X\to X$ with $r^2=r$ and
$d(x,r(x))<\varepsilon$ for all $x$, whose image misses every
endpoint of $X$.

## Proof

By [finite tree approximation](dendroid-tree-retractions.md)
the space has retractions onto finite trees with arbitrarily small
fibres. Thus [trimming](small-tree-retractions-branches.md) gives
such a map with two branches at every image point. No such point
is an [endpoint](dendroid-endpoints-branches.md). $\blacksquare$
