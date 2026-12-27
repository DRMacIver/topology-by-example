---
name: 'Cocountable refinements preserving hyperconnectedness'
kind: transfer
operator: cocountable-refinement
clauses:
  - [~arg1.baire, ~arg1.t1, ~arg1.hyperconnected, arg1.has-isolated-point, result.hyperconnected]
status: lean
lean: TopologyByExample.CocountableRefinement.preirreducibleSpace
lean_proof: >-
  fun hb ht hx ↦ or_iff_not_imp_left.mpr TopologyByExample.CocountableRefinement.preirreducibleSpace
---
## Statement

Let $X$ be a [Baire](../properties/baire.md) [$T_1$](../properties/t1.md)
space without [isolated points](../properties/has-isolated-point.md).
If $X$ is [hyperconnected](../properties/hyperconnected.md), its
[cocountable refinement](../operators/cocountable-refinement.md)
is hyperconnected.

## Proof

Any two nonempty refined open sets have nonempty
[open supports](cocountable-refinement-open-supports.md) in $X$.
These intersect by hyperconnectedness, so the refined open sets intersect. $\blacksquare$
