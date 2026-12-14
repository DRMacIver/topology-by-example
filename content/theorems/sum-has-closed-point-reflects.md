---
name: Disjoint sums reflect having a closed point
kind: transfer
operator: sum
clauses:
  - [~result.has-closed-point, arg1.has-closed-point, arg2.has-closed-point]
status: lean
lean: TopologyByExample.GapTransfers.hasClosedPoint_sum_iff
lean_proof: "fun h ↦ (let _ := h; TopologyByExample.GapTransfers.hasClosedPoint_sum_iff.1 h)"
---
## Statement

If the [disjoint sum](../operators/sum.md) $X \oplus Y$ [has a closed point](../properties/has-closed-point.md), then at least one of $X$ or $Y$ does.

## Proof

A closed singleton in $X \oplus Y$ lies in one of the summands and is closed there. $\blacksquare$
