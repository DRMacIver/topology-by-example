---
name: An Alexandrov product of dimension at most one has a normal factor
kind: transfer
operator: product
clauses:
  - [~arg1.alexandrov, ~arg2.alexandrov, ~result.dim-at-most-one, arg1.normal, arg2.normal]
lean_proof: fun _ _ _ ↦ TopologyByExample.ProductSeparation.normal_of_dimension_one
status: lean
lean: TopologyByExample.ProductSeparation.normal_of_dimension_one
---
## Statement

If $X$ and $Y$ are [Alexandrov](../properties/alexandrov.md)
and their product has [dimension at most one](../properties/dim-at-most-one.md),
then at least one factor is [normal](../properties/normal.md).

## Proof

Otherwise the product has
[dimension at least three](product-nonnormal-alexandrov-dimension.md).
