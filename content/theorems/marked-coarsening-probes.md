---
name: Maps from compactly generated spaces into a marked coarsening
kind: general
concerns:
  properties: [metrizable, k2-space, compact, k2-hausdorff]
status: lean
lean: TopologyByExample.MarkedCoarsening.continuous_iff
---
## Statement

For a metrizable space $X$ and $A\subseteq X$, let $X[A]$ retain the
old open sets missing $A$ and the old open sets with countable complement.
If $D$ is a [$k_2$-space](../properties/k2-space.md), then a map $D\to X[A]$
is continuous if and only if the same map $D\to X$ is continuous.

## Proof

*From $X$ to $X[A]$.* The identity $X\to X[A]$ is continuous.

*From $X[A]$ to $X$.* Every countable closed subset of $X$ remains
closed, since its complement is open and cocountable. The old space is
sequential with unique sequential limits and its countably compact
subsets are compact by metrizability. Hence the identity $X\to X[A]$
satisfies the [criterion for retaining maps from compactly generated
spaces](countable-closed-coarsening-compactly-generated-maps.md).
$\blacksquare$
