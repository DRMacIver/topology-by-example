---
name: Cofinite-point extensions and the homeomorphism fixed-point property
kind: transfer
operator: cofinite-point
clauses:
- - ~arg1.t2
  - arg1.has-isolated-point
  - arg1.finite
  - result.homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.HomeoGroups.cofinitePoint_homeomorphism_fixed_point_property
---
## Statement

Let $X$ be an infinite [Hausdorff](../properties/t2.md) space with no [isolated point](../properties/has-isolated-point.md), and let $E(X) = X \cup \{p\}$ be its [cofinite-point extension](../operators/cofinite-point.md). Then $E(X)$ has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Every nonempty open set of $X$ is infinite, since deleting all but one point of a finite open set would give an open singleton. Thus every neighbourhood of $p$ meets every neighbourhood of each $x\in X$. Distinct points of $X$ have disjoint open neighbourhoods in $X$, which is open in $E(X)$. Hence $p$ alone cannot be separated by disjoint neighbourhoods from any other point, so every self-homeomorphism fixes $p$. $\blacksquare$
