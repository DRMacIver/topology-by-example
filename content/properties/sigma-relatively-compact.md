---
name: σ-relatively compact
role: secondary
cross_ids:
  pi-base: P000071
lean: TopologyByExample.CoverGames.SigmaRelative X
lean_invariant: TopologyByExample.CoverGames.sigmaRelative_iff
forms:
  adjective: σ-relatively compact
  predicate: is σ-relatively compact
  negation: is not σ-relatively compact
  plural: are σ-relatively compact
  plural_negation: are not σ-relatively compact
---
## Definition

A space $X$ is **σ-relatively compact** if it is the union of countably
many sets $A_n$ such that for each $n$, every open cover of $X$ has a
finite subfamily covering $A_n$.

## Motivation

σ-relative compactness weakens [σ-compactness](sigma-compact.md) by asking only that each piece $A_n$ be covered by finitely many members of any open cover of the ambient space $X$, rather than being compact in its own subspace topology. It sits naturally between σ-compactness and the [Menger](menger.md) property in the hierarchy of selection principles and covering games. The distinction from σ-compactness is subtle and becomes visible in non-regular or non-Hausdorff spaces where relatively compact subsets need not have compact closures.
