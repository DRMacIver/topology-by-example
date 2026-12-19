---
name: Cofinite-point extensions and unique homogeneity
kind: transfer
operator: cofinite-point
clauses:
- - ~arg1.t2
  - arg1.has-isolated-point
  - arg1.finite
  - ~result.uniquely-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.cofinitePoint_not_uniquely_homogeneous
---
## Statement

Let $X$ be an infinite [Hausdorff](../properties/t2.md) space with no [isolated point](../properties/has-isolated-point.md), and let $E(X) = X \cup \{p\}$ be its [cofinite-point extension](../operators/cofinite-point.md). Then $E(X)$ is [not uniquely homogeneous](../properties/uniquely-homogeneous.md).

## Proof

By the [fixed-point argument](cofinite-point-homeo-homeomorphism-fixed-point-property.md), every self-homeomorphism of $E(X)$ fixes $p$. For $x\in X$ there is therefore no homeomorphism sending $p$ to $x$, whereas unique homogeneity requires exactly one. $\blacksquare$
