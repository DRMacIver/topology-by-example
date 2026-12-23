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

A $k_3$-space strengthens the [$k_1$-space](k1-space.md) and [$k_2$-space](k2-space.md) conditions by requiring closed sets to be detected solely by intersections with compact Hausdorff subspaces. For [Hausdorff](t2.md) spaces all three notions agree, so $k_3$-spaces are mainly used to separate the subtler non-Hausdorff variants of compact generation. Every [locally compact](locally-compact.md) Hausdorff space and every [$k_{\omega,3}$-space](k-omega-3-space.md) is a $k_3$-space.
