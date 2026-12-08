---
name: A product has the fixed-point property only if both factors do
kind: transfer
operator: product
clauses:
- - ~result.fixed-point-property
  - arg1.fixed-point-property
- - ~result.fixed-point-property
  - arg2.fixed-point-property
status: lean
lean: TopologyByExample.PolishSpaces.prod_not_fixedPointProperty_of_left
lean_proof: ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_fixedPointProperty_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_fixedPointProperty_of_right hY h⟩
---
## Statement

If the [product](../operators/product.md) $X \times Y$ has the [fixed-point property](../properties/fixed-point-property.md), then both $X$ and $Y$ have the fixed-point property.

## Proof

A fixed-point-free self-map of either factor acts on that coordinate while fixing the other to give a fixed-point-free self-map of $X \times Y$. $\blacksquare$
