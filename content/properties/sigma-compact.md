---
name: σ-compact
aliases: [sigma-compact]
cross_ids:
  steen-seebach: sigma-compact
  pi-base: P000017
  mathlib: SigmaCompactSpace
lean: SigmaCompactSpace X
lean_invariant: TopologyByExample.Homeomorph.sigmaCompactSpace_iff
forms:
  adjective: σ-compact
  predicate: is σ-compact
  negation: is not σ-compact
  plural: are σ-compact
  plural_negation: are not σ-compact
---
## Definition

A space $X$ is **σ-compact** if it is the union of countably many compact
subsets $K_0, K_1, K_2, \dots$. In particular every compact space is σ-compact
(take $K_n = X$ for every $n$), and so is the empty space.

## Motivation

σ-compactness is a natural countable generalisation of [compactness](compact.md) that captures spaces such as Euclidean spaces $\mathbb{R}^n$ and countable spaces. Every σ-compact space is Lindelöf, and in the presence of [local compactness](locally-compact.md) it is equivalent to being exhaustible by an increasing sequence of compact sets, which is essential in measure theory and analysis on manifolds. Unlike compactness, σ-compactness is not preserved by arbitrary products or even by passing to open subspaces—for instance, the irrational numbers are not σ-compact.
