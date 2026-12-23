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

A σ-compact space is a countable union of compact sets, like the [real line](../spaces/real-line/index.md). The property generalises [compactness](../theorems/compact-implies-sigma-compact.md) and implies the [Menger](menger.md) and [Lindelöf](../theorems/sigma-compact-implies-lindelof.md) properties. Every [countable](../theorems/countable-implies-sigma-compact.md) space is σ-compact, so the property says nothing about local compactness: the [rationals](../spaces/rationals/index.md) are σ-compact but not locally compact. The [Baire space $\mathbb N^{\mathbb N}$](../spaces/baire-space/index.md) is Lindelöf but not σ-compact.
