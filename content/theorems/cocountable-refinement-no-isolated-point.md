---
name: 'Cocountable refinements introduce no isolated points in crowded Baire T₁ spaces'
kind: transfer
operator: cocountable-refinement
clauses:
  - [~arg1.baire, ~arg1.t1, ~result.has-isolated-point, arg1.has-isolated-point]
status: lean
lean: TopologyByExample.CocountableRefinement.not_hasIsolatedPoint
lean_proof: >-
  fun hb ht hx ↦ Classical.byContradiction fun hi ↦ TopologyByExample.CocountableRefinement.not_hasIsolatedPoint hi hx
---
## Statement

Let $X$ be a [Baire](../properties/baire.md) [$T_1$](../properties/t1.md)
space without [isolated points](../properties/has-isolated-point.md).
Then its [cocountable refinement](../operators/cocountable-refinement.md)
also has no isolated point.

## Proof

No nonempty open set of $X$ is countable, since the complements
of singletons are dense open and $X$ is Baire. Removing countably
many points from such an open set cannot leave a singleton. $\blacksquare$
