---
name: Continuous maps from dense subspaces of extremally disconnected spaces to compact Hausdorff spaces extend
kind: general
concerns: {properties: [extremally-disconnected, compact, t2]}
status: lean
lean: TopologyByExample.SpreadClosure.exists_continuous_extension
---
## Statement

Every continuous map from a dense subspace $S$ of an
[extremally disconnected](../properties/extremally-disconnected.md)
space $X$ to a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space $K$ is the restriction of a continuous map $X\to K$.

## Proof

Fix $x\in X$ and consider the filter on $S$ of traces of
neighbourhoods of $x$. Its image under the map has a cluster
point in $K$ by compactness.

Suppose there were two distinct cluster points. Choose disjoint open
neighbourhoods of them. Their inverse images in $S$ are disjoint
open sets both having $x$ in their closures in $X$. Write those
relative open sets as traces of open subsets of $X$. These open
subsets are disjoint by density. In an extremally disconnected
space disjoint open sets have disjoint closures, a contradiction.

A filter on a compact space with a unique cluster point converges
to it, since otherwise it clusters in the closed complement of
some neighbourhood of the point. Assign the unique limit to $x$.
At points of $S$ this recovers the given map. To check continuity,
choose a closed neighbourhood of the limit inside any prescribed
neighbourhood. The map sends the trace of an open neighbourhood of
$x$ into this closed set, so every assigned limit on that open
neighbourhood is in the same closed set. $\blacksquare$
