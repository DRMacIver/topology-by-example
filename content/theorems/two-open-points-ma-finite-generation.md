---
name: Infinite generation in small two-point extensions under Martin’s axiom
kind: transfer
operator: two-open-points
clauses:
  - [~arg1.cardinality-less-than-c, ~arg1.t1, arg1.finite, ~result.finitely-generated-homology]
  - [~arg1.cardinality-less-than-c, ~arg1.t1, arg1.finite, ~result.finitely-generated-fundamental-group]
axioms: [martins-axiom-sigma-centred]
status: lean
lean: TopologyByExample.TwoOpenPoints.not_fg_ma
lean_proof: >-
  ⟨fun hc ht hg ↦ by_contra fun hf ↦ (@TopologyByExample.TwoOpenPoints.not_fg_ma X _ ht a1 hc hf).1 hg,
  fun hc ht hg ↦ by_contra fun hf ↦ (@TopologyByExample.TwoOpenPoints.not_fg_ma X _ ht a1 hc hf).2 hg⟩
---
## Statement

Assume [Martin’s axiom for σ-centred posets](../axioms/martins-axiom-sigma-centred.md).
For an infinite [$T_1$](../properties/t1.md) space of
[cardinality less than the continuum](../properties/cardinality-less-than-c.md),
the [extension by two isolated points](../operators/two-open-points.md)
has neither [finitely generated total homology](../properties/finitely-generated-homology.md)
nor [finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md).

## Proof

By the assumption, the
[compact partition number equals the continuum](ma-sigma-centred-compact-partition-number.md).
Apply the [infinite generation criterion](two-open-points-finite-generation.md). $\blacksquare$
