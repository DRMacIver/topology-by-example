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

In a $k_1$-space the topology is determined by the compact subspaces, so the continuity of a map from the space can be checked on them. Every [weakly locally compact](../theorems/weakly-locally-compact-implies-k1-space.md) space is a $k_1$-space, and so is every [sequential](sequential.md) space, in particular every first countable one. There are three common versions of the notion, which agree for Hausdorff spaces: [$k_3$](k3-space.md) implies [$k_2$](k2-space.md), and $k_2$ implies [$k_1$](../theorems/k2-space-implies-k1-space.md). The [Arens–Fort space](../spaces/arens-fort-space/index.md) is not a $k_1$-space.
