---
name: Every R₀ space with a generic point is indiscrete
kind: implication
hypotheses: [has-generic-point, r0]
conclusion: indiscrete
cross_ids:
  pi-base: [T000595]
status: lean
lean: TopologyByExample.HasGenericPoint.indiscrete
---
## Statement

Every R₀ space with a generic point is indiscrete.

## Proof

Let $p$ be generic and let $U$ be a nonempty open set. Then $p\in U$.
Each point $x$ lies in $\overline{\{p\}}$, so by the [R₀ property](../properties/r0.md)
$p\in\overline{\{x\}}$. Thus $U$ contains $x$. $\blacksquare$
