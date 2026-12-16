---
name: 'Extremally disconnected GO-spaces are discrete'
kind: implication
hypotheses: [go-space, extremally-disconnected]
conclusion: discrete
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.discrete_of_extremallyDisconnected
cross_ids:
  pi-base: [T000539]
---
## Statement

Every extremally disconnected GO-space is discrete.

## Proof

Suppose $x$ belongs to the closure of the points below it. Every
$a<x$ has a point strictly between it and $x$, since the strict upper
ray at $a$ is open. Strict rays are open by $T_1$ and the existence
of convex neighbourhood bases.

Choose a maximal disjoint family of open intervals $(a,b)$ with $b<x$
and at least two points each. For each $y<x$ some interval in the
family lies entirely above $y$. Indeed, if every member contained
a point at or below $y$, at most one could also contain points above
$y$ by convexity and disjointness. Beyond its upper endpoint, or
beyond $y$ if there is no such interval, a new interval with at least
two points could be added.

In each interval take two disjoint nonempty open subsets, possible
since GO-spaces are Hausdorff. The union of the first choices and
the union of the second choices are disjoint open sets, both with
$x$ in their closure by convexity of basic neighbourhoods. This
contradicts extremal disconnectedness, since the closure of the first
union is open and misses the second union. Thus $x$ cannot be approached
from below or, by symmetry, from above. Hence every point is isolated.
$\blacksquare$
