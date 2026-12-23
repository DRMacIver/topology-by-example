---
name: σ-relatively compact
role: secondary
counted: false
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

A set is compact relative to the space if every open cover of the whole space has a finite subfamily covering the set. A σ-relatively compact space is a countable union of such sets. This generalises [σ-compactness](../theorems/sigma-compact-implies-sigma-relatively-compact.md), and for [regular](../theorems/regular-sigma-relatively-compact-implies-sigma-compact.md) spaces the two agree. It is exactly the condition under which the second player in the Menger game has a winning strategy that uses only the current cover and the turn number, so it is equivalent to being [Markov Menger](../theorems/markov-menger-implies-sigma-relatively-compact.md).
