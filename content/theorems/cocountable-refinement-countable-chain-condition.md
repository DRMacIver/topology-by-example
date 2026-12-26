---
name: 'The countable chain condition in cocountable refinements'
kind: transfer
operator: cocountable-refinement
clauses:
  - [~arg1.baire, ~arg1.t1, ~arg1.countable-chain-condition, arg1.has-isolated-point, result.countable-chain-condition]
  - [~result.countable-chain-condition, arg1.countable-chain-condition]
status: lean
lean: TopologyByExample.CocountableRefinement.preserve_ccc
lean_proof: >-
  ⟨fun hb ht hc ↦ or_iff_not_imp_left.mpr (fun hi ↦ TopologyByExample.CocountableRefinement.preserve_ccc hi hc), TopologyByExample.CocountableRefinement.reflect_ccc⟩
---
## Statement

Let $X$ be a [Baire](../properties/baire.md) [$T_1$](../properties/t1.md)
space without [isolated points](../properties/has-isolated-point.md).
If $X$ satisfies the [countable chain condition](../properties/countable-chain-condition.md)
so does its [cocountable refinement](../operators/cocountable-refinement.md).
Conversely, for any $X$, the condition on the refinement implies the
condition on $X$.

## Proof

For a pairwise disjoint family of nonempty refined open sets $W$,
the [corresponding open sets $E(W)$](cocountable-refinement-open-supports.md)
in $X$ are nonempty and pairwise disjoint. In particular they are
distinct, so countability of the latter family gives countability of
the former.

Conversely, a pairwise disjoint family of nonempty original open sets
is still such a family in the refinement. $\blacksquare$
