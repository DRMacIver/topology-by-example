---
name: A space that is a topological manifold with boundary and totally disconnected is discrete
kind: implication
hypotheses:
- topological-manifold-with-boundary
- totally-disconnected
conclusion: discrete
status: lean
lean: TopologyByExample.ForbiddenTriples.m1_2
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.m1_2 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is a topological manifold with boundary](../properties/topological-manifold-with-boundary.md) and [is totally disconnected](../properties/totally-disconnected.md), then $X$ [is discrete](../properties/discrete.md).

## Proof

Take any $x\in X$ and a chart sending $x$ to $p\in H^n$. If $n\ge 1$,
a short line segment starting at $p$ in the positive last coordinate
direction lies in the chart image, even when $p$ is on the boundary.
The inverse chart would carry it to a connected subset of $X$ with
more than one point. Thus $n=0$, so the chart domain is the open
singleton $\{x\}$. Every point is therefore isolated. $\blacksquare$

## Examples

* [The unit interval](../spaces/unit-interval/index.md) is not discrete and is a topological manifold with boundary.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not discrete and is totally disconnected.
* [The one-point space](../spaces/one-point-space/index.md) is a topological manifold with boundary and is totally disconnected.
