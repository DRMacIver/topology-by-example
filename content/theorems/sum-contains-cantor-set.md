---
name: Cantor sets in disjoint sums
kind: transfer
operator: sum
clauses:
  - [~result.contains-cantor-set, arg1.contains-cantor-set, arg2.contains-cantor-set]
  - [~arg1.contains-cantor-set, result.contains-cantor-set]
  - [~arg2.contains-cantor-set, result.contains-cantor-set]
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.ContainsCantorSet.sum_iff.mp h,
  fun h ↦ TopologyByExample.ContainsCantorSet.sum_iff.mpr (Or.inl h),
  fun h ↦ TopologyByExample.ContainsCantorSet.sum_iff.mpr (Or.inr h)⟩
status: lean
lean: TopologyByExample.ContainsCantorSet.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) of $X$ and $Y$ [contains a Cantor set](../properties/contains-cantor-set.md)
if and only if at least one summand contains a Cantor set.

## Proof

A Cantor set in the sum meets each summand in a closed
subset of the Cantor set. At least one intersection is uncountable,
so use the [closed trace theorem](cantor-closed-trace.md).
The converse follows from the embeddings of the summands. $\blacksquare$
