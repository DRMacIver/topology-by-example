---
name: 'Almost Lindelöfness in cocountable refinements'
kind: transfer
operator: cocountable-refinement
clauses:
  - [~arg1.baire, ~arg1.t1, ~arg1.almost-lindelof, arg1.has-isolated-point, result.almost-lindelof]
  - [~result.almost-lindelof, arg1.almost-lindelof]
status: lean
lean: TopologyByExample.CocountableRefinement.almostLindelof_iff
lean_proof: >-
  ⟨fun hb ht hx ↦ or_iff_not_imp_left.mpr (fun hi ↦ (TopologyByExample.CocountableRefinement.almostLindelof_iff hi).mpr hx),
  fun hr ↦ TopologyByExample.AlmostLindelofSpace.image hr TopologyByExample.CocountableRefinement.continuous_toOrig
  TopologyByExample.CocountableRefinement.toOrig_surjective⟩
---
## Statement

If a [Baire](../properties/baire.md) [$T_1$](../properties/t1.md)
space $X$ without [isolated points](../properties/has-isolated-point.md)
is [almost Lindelöf](../properties/almost-lindelof.md), then its
[cocountable refinement](../operators/cocountable-refinement.md)
is almost Lindelöf. Conversely, if the refinement is almost Lindelöf,
then so is $X$, without further hypotheses.

## Proof

Suppose first that $X$ is almost Lindelöf, Baire and $T_1$,
with no isolated points. Replace each refined open set $W$ by the
[open set $E(W)$](cocountable-refinement-open-supports.md) in $X$
containing it. Given a refined open cover, the $E(W)$ cover $X$.
Choose countably many indices whose $E(W)$ have closures covering $X$.
These closures equal the refined closures of the corresponding $W$,
so those members suffice.

Conversely, the identity from the refinement onto $X$ is continuous.
Apply [preservation under continuous surjections](almost-lindelof-continuous-images.md). $\blacksquare$
