---
name: '$k_1$-space'
role: secondary
cross_ids:
  pi-base: P000140
lean: CompactlyCoherentSpace X
lean_invariant: TopologyByExample.CompactTests.coherent_iff
forms:
  adjective: '$k_1$-space'
  predicate: 'is a $k_1$-space'
  negation: 'is not a $k_1$-space'
  plural: 'are $k_1$-spaces'
  plural_negation: 'are not $k_1$-spaces'
---
## Definition

A space $X$ is a **$k_1$-space**, or **compactly coherent**, if a subset $A\subseteq X$
is closed whenever $A\cap K$ is closed in $K$ for every
[compact](compact.md) subspace $K$ of $X$.

## Motivation

Compactly coherent spaces, or $k_1$-spaces, are spaces whose topology is completely determined by their compact subspaces, generalising both [locally compact](locally-compact.md) spaces and [sequential](sequential.md) spaces (including all [first-countable](first-countable.md) spaces). They form a natural setting in algebraic topology and homotopy theory because continuity of maps out of a $k_1$-space can be tested on compact subspaces. Comparing $k_1$-spaces with [$k_2$-spaces](k2-space.md) and [$k_3$-spaces](k3-space.md) clarifies how the definition of a compactly generated space behaves without assuming the Hausdorff axiom.
