---
name: Cofinite-point extensions and topological group structures
kind: transfer
operator: cofinite-point
clauses:
- - ~arg1.t2
  - arg1.has-isolated-point
  - arg1.finite
  - ~result.admits-topological-group-structure
status: lean
lean: TopologyByExample.HomeoGroups.cofinitePoint_not_topological_group
---
## Statement

Let $X$ be an infinite [Hausdorff](../properties/t2.md) space with no [isolated point](../properties/has-isolated-point.md), and let $E(X) = X \cup \{p\}$ be its [cofinite-point extension](../operators/cofinite-point.md). Then $E(X)$ [admits no topological group structure](../properties/admits-topological-group-structure.md).

## Proof

By the [fixed-point argument](cofinite-point-homeo-homeomorphism-fixed-point-property.md), every self-homeomorphism of $E(X)$ fixes $p$. In a topological group the left translation by $xp^{-1}$ would send $p$ to any prescribed $x\in X$. $\blacksquare$
