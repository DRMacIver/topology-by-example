---
name: Evaluation reflects the groupable ω-subcover property to the target
kind: transfer
operator: pointwise-function-space
conditions: [arg1.nonempty]
clauses:
  - [~result.omega-choose-groupable, arg2.omega-choose-groupable]
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.target
---
## Statement

For nonempty $X$, if [the pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has the [groupable ω-subcover property](../properties/omega-choose-groupable.md),
then so does $Y$.

## Proof

Evaluation at one point is continuous and surjective, since all
constant functions are available. Apply
[preservation under continuous images](omega-choose-groupable-continuous-images.md). $\blacksquare$
