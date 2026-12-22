---
name: Cardinality of a product below every measurable cardinal
kind: transfer
operator: product
clauses:
  - [~arg1.below-measurable, ~arg2.below-measurable, result.below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.prod
---
## Statement

If $X$ and $Y$ each have
[cardinality below every measurable cardinal](../properties/below-measurable.md),
so does the [product](../operators/product.md) $X\times Y$.

## Proof

Let $\mathcal U$ be a countably complete ultrafilter on the product.
Its images under the two projections are countably complete ultrafilters
and therefore principal. Hence $\mathcal U$ contains a fibre of each
projection. Their intersection is a singleton, so $\mathcal U$ is
principal. $\blacksquare$
