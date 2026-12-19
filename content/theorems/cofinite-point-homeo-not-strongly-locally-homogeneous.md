---
name: Cofinite-point extensions and strong local homogeneity
kind: transfer
operator: cofinite-point
clauses:
- - ~arg1.t2
  - arg1.has-isolated-point
  - arg1.finite
  - ~result.strongly-locally-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.cofinitePoint_not_strongly_locally_homogeneous
---
## Statement

Let $X$ be an infinite [Hausdorff](../properties/t2.md) space with no [isolated point](../properties/has-isolated-point.md), and let $E(X) = X \cup \{p\}$ be its [cofinite-point extension](../operators/cofinite-point.md). Then $E(X)$ is [not strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

By the [fixed-point argument](cofinite-point-homeo-homeomorphism-fixed-point-property.md), every self-homeomorphism of $E(X)$ fixes $p$. Every basic neighbourhood of $p$ contains a point of $X$ since it is cofinite. No homeomorphism can move $p$ to that point. $\blacksquare$
