---
name: 'Cut points are closed or isolated'
kind: implication
hypotheses: [has-cut-point, ~has-closed-point]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.HasCutPoint.hasIsolatedPoint
cross_ids:
  pi-base: [T000631]
---
## Statement

A space with a [cut point](../properties/has-cut-point.md) and no closed point has an isolated point.

## Proof

Let $p$ be a cut point and take the closures of the two pieces of a separation of the punctured space. Their intersection is contained in $\{p\}$ and cannot equal it since $p$ is not closed. Thus the closures are disjoint. Their union misses $p$, since otherwise the whole space would be disconnected. Its complement $\{p\}$ is open. $\blacksquare$
