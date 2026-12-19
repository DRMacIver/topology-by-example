---
name: Nonempty products reflect the groupable ω-subcover property
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.omega-choose-groupable, arg1.omega-choose-groupable]
  - [~result.omega-choose-groupable, arg2.omega-choose-groupable]
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.factors
---
## Statement

If a nonempty [product](../operators/product.md) has the
[groupable ω-subcover property](../properties/omega-choose-groupable.md),
then so does each factor.

## Proof

The projections are continuous surjections. Apply
[preservation under continuous images](omega-choose-groupable-continuous-images.md). $\blacksquare$
