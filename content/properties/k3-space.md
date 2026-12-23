---
name: '$k_3$-space'
role: secondary
cross_ids:
  pi-base: P000142
lean: TopologyByExample.CompactTests.KThree X
lean_invariant: TopologyByExample.CompactTests.three_iff
forms:
  adjective: '$k_3$-space'
  predicate: 'is a $k_3$-space'
  negation: 'is not a $k_3$-space'
  plural: 'are $k_3$-spaces'
  plural_negation: 'are not $k_3$-spaces'
---
## Definition

A space $X$ is a **$k_3$-space** if a subset $A\subseteq X$
is closed whenever $A\cap K$ is closed in $K$ for every
[compact](compact.md) [Hausdorff](t2.md) subspace $K$ of $X$.

## Motivation

A $k_3$-space is determined by its compact Hausdorff subspaces. This is the strongest of the three common versions of compact generation: it implies being a [$k_2$-space](../theorems/k3-space-implies-k2-space.md), and hence a [$k_1$-space](k1-space.md). For [Hausdorff](t2.md) spaces all three agree. Without that axiom they differ, and a $k_3$-space must at least be [T₁](../theorems/k3-space-implies-t1.md). An infinite set with the [cofinite topology](../theorems/has-cofinite-topology-not-finite-implies-not-k3-space.md) is not a $k_3$-space, although it is compact.
