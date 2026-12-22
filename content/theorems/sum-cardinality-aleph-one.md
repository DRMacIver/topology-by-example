---
name: 'Sums of cardinality $\aleph_1$'
kind: transfer
operator: sum
clauses:
  - [~arg1.cardinality-aleph-one, ~arg2.cardinality-aleph-one, result.cardinality-aleph-one]
  - [~arg1.cardinality-aleph-one, ~arg2.countable, result.cardinality-aleph-one]
  - [~arg1.countable, ~arg2.cardinality-aleph-one, result.cardinality-aleph-one]
status: lean
lean: TopologyByExample.CardinalBounds.alephOne_sum_left
lean_proof: ⟨fun h k ↦ TopologyByExample.CardinalBounds.alephOne_sum_left h k.le, fun h k ↦ by let _ := k; exact TopologyByExample.CardinalBounds.alephOne_sum_left h (Cardinal.mk_le_aleph0.trans (Cardinal.aleph0_le_aleph 1)), fun h k ↦ by let _ := h; exact TopologyByExample.CardinalBounds.alephOne_sum_right (Cardinal.mk_le_aleph0.trans (Cardinal.aleph0_le_aleph 1)) k⟩
---
## Statement

If one of $X$ and $Y$ has [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) and the other has cardinality $\aleph_1$ or is
[countable](../properties/countable.md), then their [disjoint sum](../operators/sum.md) has cardinality $\aleph_1$.

## Proof

A sum of two cardinals of which one is infinite is the larger of the two. $\blacksquare$
