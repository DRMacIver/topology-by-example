---
name: Cofinite-point extensions and countable dense homogeneity
kind: transfer
operator: cofinite-point
clauses:
- - ~arg1.t2
  - arg1.has-isolated-point
  - arg1.finite
  - ~arg1.separable
  - ~result.countable-dense-homogeneous
- - arg1.separable
  - result.countable-dense-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.cofinitePoint_countable_dense_homogeneous
---
## Statement

Let $X$ be an infinite [Hausdorff](../properties/t2.md) space with no [isolated point](../properties/has-isolated-point.md), and let $E(X) = X \cup \{p\}$ be its [cofinite-point extension](../operators/cofinite-point.md). If $X$ is separable, $E(X)$ is [not countable dense homogeneous](../properties/countable-dense-homogeneous.md). Without any hypothesis on $X$, if $X$ is not separable then $E(X)$ is countable dense homogeneous.

## Proof

*If $X$ is separable.* Let $D$ be countable and dense in $X$. Every neighbourhood of $p$ meets $X$ in a nonempty open set since $X$ is infinite. Thus $D$ and $D\cup\{p\}$ are countable and dense in $E(X)$. By the [fixed-point argument](cofinite-point-homeo-homeomorphism-fixed-point-property.md), every self-homeomorphism of $E(X)$ fixes $p$. Hence none carries one set onto the other.

*If $X$ is nonseparable.* For any $X$, a dense subset of $E(X)$ meets the open subspace $X$ in a dense subset. Thus $E(X)$ has no countable dense subsets and the condition holds vacuously. $\blacksquare$
