---
name: Cofinite-point extensions and open orbits
kind: transfer
operator: cofinite-point
clauses:
- - ~arg1.t2
  - arg1.has-isolated-point
  - arg1.finite
  - ~result.open-orbits
status: lean
lean: TopologyByExample.HomeoGroups.cofinitePoint_not_open_orbits
---
## Statement

Let $X$ be an infinite [Hausdorff](../properties/t2.md) space with no [isolated point](../properties/has-isolated-point.md), and let $E(X) = X \cup \{p\}$ be its [cofinite-point extension](../operators/cofinite-point.md). Then $E(X)$ does not have [open orbits](../properties/open-orbits.md).

## Proof

By the [fixed-point argument](cofinite-point-homeo-homeomorphism-fixed-point-property.md), every self-homeomorphism of $E(X)$ fixes $p$. The orbit $\{p\}$ is not open, since its complement is infinite. $\blacksquare$
