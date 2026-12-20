---
name: A cardinal bound on the open extension bounds the original space
kind: transfer
operator: open-extension
clauses:
  - [~result.below-measurable, arg1.below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.of_openExtension
---
## Statement

If the [open extension](../operators/open-extension.md) of $X$ has
[cardinality below every measurable cardinal](../properties/below-measurable.md),
then so does $X$.

## Proof

The original space is a subset of its open extension. $\blacksquare$
