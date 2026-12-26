---
name: 'Weak Lindelöfness in cocountable refinements'
kind: transfer
operator: cocountable-refinement
clauses:
  - [~arg1.baire, ~arg1.t1, ~arg1.weakly-lindelof, arg1.has-isolated-point, result.weakly-lindelof]
  - [~result.weakly-lindelof, arg1.weakly-lindelof]
status: lean
lean: TopologyByExample.CocountableRefinement.weaklyLindelof_iff
lean_proof: >-
  ⟨fun hb ht hx ↦ or_iff_not_imp_left.mpr (fun hi ↦ (TopologyByExample.CocountableRefinement.weaklyLindelof_iff hi).mpr hx),
  fun hr ↦ TopologyByExample.WeaklyLindelofSpace.image TopologyByExample.CocountableRefinement.continuous_toOrig TopologyByExample.CocountableRefinement.toOrig_surjective⟩
---
## Statement

If a [Baire](../properties/baire.md) [$T_1$](../properties/t1.md)
space $X$ without [isolated points](../properties/has-isolated-point.md)
is [weakly Lindelöf](../properties/weakly-lindelof.md), then its
[cocountable refinement](../operators/cocountable-refinement.md)
is weakly Lindelöf. Conversely, if the refinement is weakly Lindelöf,
then so is $X$, without further hypotheses.

## Proof

Suppose first that $X$ is weakly Lindelöf, Baire and $T_1$,
with no isolated points. Replace each refined open set $W$ by the
[open set $E(W)$](cocountable-refinement-open-supports.md) in $X$
containing it. Given a refined open cover, the $E(W)$ cover $X$.
Choose countably many with dense union. Each nonempty refined open
set $V$ has $E(V)$ meeting some chosen $E(W)$, so $V$ meets this
$W$. Thus the corresponding refined open sets have dense union.

Conversely, every open cover of $X$ is a refined open cover,
and a union dense in the refinement is dense in $X$. $\blacksquare$
