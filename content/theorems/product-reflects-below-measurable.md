---
name: A cardinal bound on a nonempty product bounds both factors
kind: transfer
operator: product
clauses:
  - [~result.below-measurable, arg1.below-measurable]
  - [~result.below-measurable, arg2.below-measurable]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.BelowMeasurable.of_prod
---
## Statement

If $X$ and $Y$ are nonempty and $X\times Y$ has
[cardinality below every measurable cardinal](../properties/below-measurable.md),
then so do $X$ and $Y$.

## Proof

Fix $(x_0,y_0)\in X\times Y$. The maps $x\mapsto (x,y_0)$ and
$y\mapsto (x_0,y)$ inject the factors into the product. $\blacksquare$
