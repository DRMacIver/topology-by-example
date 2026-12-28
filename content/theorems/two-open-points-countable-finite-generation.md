---
name: Infinite generation in two-point extensions of countably infinite spaces
kind: transfer
operator: two-open-points
clauses:
  - [~arg1.countably-infinite, ~arg1.t1, ~result.finitely-generated-homology]
  - [~arg1.countably-infinite, ~arg1.t1, ~result.finitely-generated-fundamental-group]
status: lean
lean: TopologyByExample.TwoOpenPoints.not_fg_countable
lean_proof: >-
  ⟨fun hc ht ↦ (@TopologyByExample.TwoOpenPoints.not_fg_countable X _ ht hc).1,
  fun hc ht ↦ (@TopologyByExample.TwoOpenPoints.not_fg_countable X _ ht hc).2⟩
---
## Statement

For a [countably infinite](../properties/countably-infinite.md)
[$T_1$](../properties/t1.md) space the
[extension by two isolated points](../operators/two-open-points.md)
has neither [finitely generated total homology](../properties/finitely-generated-homology.md)
nor [finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md).

## Proof

The [compact partition number](compact-partition-number.md) is
uncountable, so the [infinite generation criterion](two-open-points-finite-generation.md)
applies. $\blacksquare$
