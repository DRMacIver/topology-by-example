---
name: Disjoint sums preserve having a closed point
kind: transfer
operator: sum
clauses:
  - [~arg1.has-closed-point, result.has-closed-point]
  - [~arg2.has-closed-point, result.has-closed-point]
status: lean
lean: TopologyByExample.hasClosedPoint_sum_left
lean_proof: "⟨fun h ↦ by let := h; exact TopologyByExample.hasClosedPoint_sum_left, fun h ↦ by let := h; exact TopologyByExample.hasClosedPoint_sum_right⟩"
---
## Statement

If either summand [has a closed point](../properties/has-closed-point.md), then
so does the [disjoint sum](../operators/sum.md) $X \sqcup Y$.

## Proof

Both summands sit as closed subspaces of $X \sqcup Y$, so a closed singleton in
either summand maps to a closed singleton in the sum.
