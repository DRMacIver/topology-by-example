---
name: Continuous maps agreeing at nonisolated points
kind: general
concerns: {properties: [countable-extent, metrizable]}
status: lean
lean: TopologyByExample.FunctionallyCountable.countable_disagreement
---
## Statement

Suppose $E$ has [countable extent](../properties/countable-extent.md).
Two continuous maps from $E$ into the same [metrizable](../properties/metrizable.md)
space which agree at every nonisolated point disagree on at most countably many points.

## Proof

Choose a compatible metric $d$ and call the maps $f,g$. For each
$n\in\mathbb N$ the set
$$
D_n=\{x\in E:d(f(x),g(x))\ge 1/(n+1)\}
$$
is closed and consists of isolated points, so is countable by countable extent.
The union of the sets $D_n$ is the set of all points of disagreement. $\blacksquare$
