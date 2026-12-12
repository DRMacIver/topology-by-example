---
name: Hyperconnected spaces with an isolated point have a generic point
kind: implication
hypotheses: [hyperconnected, has-isolated-point]
conclusion: has-generic-point
cross_ids:
  pi-base: [T000597]
status: lean
lean: TopologyByExample.HasGenericPoint.of_isolated
---
## Statement

Hyperconnected spaces with an isolated point have a generic point.

## Proof

Let $p$ be an isolated point. Every nonempty open set meets the open
singleton $\{p\}$ and therefore contains $p$. $\blacksquare$
