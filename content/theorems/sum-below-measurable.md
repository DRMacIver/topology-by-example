---
name: Cardinality of a disjoint sum below every measurable cardinal
kind: transfer
operator: sum
clauses:
  - [~arg1.below-measurable, ~arg2.below-measurable, result.below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.sum
---
## Statement

If $X$ and $Y$ each have
[cardinality below every measurable cardinal](../properties/below-measurable.md),
so does the [disjoint sum](../operators/sum.md) $X\sqcup Y$.

## Proof

If either summand is empty the conclusion is immediate. Otherwise
fix $x_0\in X$ and $y_0\in Y$. Send $x$ in the first summand to
$(0,x,y_0)$ and $y$ in the second to $(1,x_0,y)$. This embeds the underlying
set in $\{0,1\}\times X\times Y$, whose cardinality has the required
bound by the [product theorem](product-below-measurable.md).
The bound therefore holds for the sum. $\blacksquare$
