---
name: A cardinal bound on a disjoint sum bounds both summands
kind: transfer
operator: sum
clauses:
  - [~result.below-measurable, arg1.below-measurable]
  - [~result.below-measurable, arg2.below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.of_sum
---
## Statement

If a [disjoint sum](../operators/sum.md) has
[cardinality below every measurable cardinal](../properties/below-measurable.md),
then so does each summand.

## Proof

Each summand injects into the sum, so its cardinality is at most that of
the sum. $\blacksquare$
