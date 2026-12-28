---
name: Infinite generation in two-point extensions at $\aleph_1$
kind: transfer
operator: two-open-points
clauses:
  - [~arg1.cardinality-aleph-one, ~arg1.t1, ~result.finitely-generated-homology]
  - [~arg1.cardinality-aleph-one, ~arg1.t1, ~result.finitely-generated-fundamental-group]
axioms: ['~interval-aleph-one-closed-partition']
status: lean
lean: TopologyByExample.TwoOpenPoints.not_fg_one
lean_proof: >-
  ⟨fun hc ht ↦ (@TopologyByExample.TwoOpenPoints.not_fg_one X _ ht a1 hc).1,
  fun hc ht ↦ (@TopologyByExample.TwoOpenPoints.not_fg_one X _ ht a1 hc).2⟩
---
## Statement

Assume [$[0,1]$ cannot be partitioned into $\aleph_1$ nonempty closed sets](../axioms/interval-aleph-one-closed-partition.md).
For a [$T_1$](../properties/t1.md) space of
[size $\aleph_1$](../properties/cardinality-aleph-one.md), the
[extension by two isolated points](../operators/two-open-points.md)
has neither [finitely generated total homology](../properties/finitely-generated-homology.md)
nor [finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md).

## Proof

The [compact partition number](compact-partition-number.md) is
uncountable, and the [interval criterion](compact-partition-number-aleph-one.md)
rules out equality with $\aleph_1$. Apply the
[infinite generation criterion](two-open-points-finite-generation.md). $\blacksquare$
