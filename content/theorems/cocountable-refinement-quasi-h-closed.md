---
name: 'Quasi-H-closedness in cocountable refinements'
kind: transfer
operator: cocountable-refinement
clauses:
  - [~arg1.baire, ~arg1.t1, ~arg1.quasi-h-closed, arg1.has-isolated-point, result.quasi-h-closed]
  - [~result.quasi-h-closed, arg1.quasi-h-closed]
status: lean
lean: TopologyByExample.CocountableRefinement.quasiHClosed_iff
lean_proof: >-
  ⟨fun hb ht hx ↦ or_iff_not_imp_left.mpr (fun hi ↦ (TopologyByExample.CocountableRefinement.quasiHClosed_iff hi).mpr hx),
  fun hr ↦ TopologyByExample.QuasiHClosedSpace.image hr TopologyByExample.CocountableRefinement.continuous_toOrig
  TopologyByExample.CocountableRefinement.toOrig_surjective⟩
---
## Statement

If a [Baire](../properties/baire.md) [$T_1$](../properties/t1.md)
space $X$ without [isolated points](../properties/has-isolated-point.md)
is [quasi-H-closed](../properties/quasi-h-closed.md), then its
[cocountable refinement](../operators/cocountable-refinement.md)
is quasi-H-closed. Conversely, if the refinement is quasi-H-closed,
then so is $X$, without further hypotheses.

## Proof

Suppose first that $X$ is quasi-H-closed, Baire and $T_1$,
with no isolated points. Replace each refined open set $W$ by the
[open set $E(W)$](cocountable-refinement-open-supports.md) in $X$
containing it. Given a refined open cover, the $E(W)$ cover $X$.
Choose finitely many indices whose $E(W)$ have closures covering $X$.
These closures equal the refined closures of the corresponding $W$,
so those members suffice.

Conversely, the identity from the refinement onto $X$ is continuous.
Apply [preservation under continuous surjections](quasi-h-closed-continuous-images.md). $\blacksquare$
