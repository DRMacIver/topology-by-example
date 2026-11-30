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
