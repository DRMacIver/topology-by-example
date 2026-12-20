---
name: 'Extending continuous maps over cofinite layers'
kind: general
concerns: {operators: [cofinite-layer]}
status: lean
lean: TopologyByExample.CofiniteLayer.continuous_map
---
## Statement

Let $D,D'$ be arbitrary sets adjoined to spaces $X,X'$ respectively
as [cofinite layers](../operators/cofinite-layer.md). For every continuous
map $f\colon X\to X'$ and every injection $g\colon D\to D'$, the map
$X\cup D\to X'\cup D'$ given by $f$ on $X$ and $g$ on $D$ is continuous.

## Proof

The inverse image of the empty set is empty. For a nonempty open set $U$
in $X'\cup D'$, the trace of the inverse image on $X$ is
$f^{-1}(U\cap X')$, which is open. On $D$ the inverse image misses only
$g^{-1}(D'\setminus U)$, a finite set by injectivity of $g$. $\blacksquare$
