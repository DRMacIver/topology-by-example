---
name: 'A countable dense set obstructs quasi-regularity of the cocountable refinement'
kind: transfer
operator: cocountable-refinement
clauses:
  - [~arg1.baire, ~arg1.t1, ~arg1.separable, ~result.quasi-regular, arg1.has-isolated-point]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.CocountableRefinement.not_quasiRegularSpace
lean_proof: >-
  fun hb ht hs hq ↦ Classical.byContradiction fun hi ↦ TopologyByExample.CocountableRefinement.not_quasiRegularSpace hi hq
---
## Statement

Let $X$ be a [Baire](../properties/baire.md) [$T_1$](../properties/t1.md)
space without [isolated points](../properties/has-isolated-point.md).
If $X$ is nonempty and [separable](../properties/separable.md),
the [cocountable refinement](../operators/cocountable-refinement.md)
of $X$ is not [quasi-regular](../properties/quasi-regular.md).

## Proof

Let $D$ be countable dense in $X$. Its complement is open in
the refinement and nonempty, since the complements of its singletons
are dense open in $X$. The [refined closure](cocountable-refinement-open-supports.md)
of any nonempty refined open set $W$ contains the nonempty original
open set $E(W)$, and hence meets $D$. No such closure can lie in
the complement of $D$. $\blacksquare$
