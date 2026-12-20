---
name: Cofinite-point extensions and strong 2-homogeneity
kind: transfer
operator: cofinite-point
clauses:
- - ~arg1.t2
  - arg1.has-isolated-point
  - arg1.finite
  - ~result.strongly-2-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.cofinitePoint_not_strongly_2_homogeneous
---
## Statement

Let $X$ be an infinite [Hausdorff](../properties/t2.md) space with no [isolated point](../properties/has-isolated-point.md), and let $E(X) = X \cup \{p\}$ be its [cofinite-point extension](../operators/cofinite-point.md). Then $E(X)$ is [not strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).

## Proof

By the [fixed-point argument](cofinite-point-homeo-homeomorphism-fixed-point-property.md), every self-homeomorphism of $E(X)$ fixes $p$. For $x\in X$ the ordered pair $(p,x)$ therefore cannot be carried to $(x,p)$. $\blacksquare$
