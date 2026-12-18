---
name: Products of well-based spaces with indiscrete spaces are well-based
kind: transfer
operator: product
clauses:
  - [~arg2.indiscrete, ~arg1.well-based, result.well-based]
  - [~arg1.indiscrete, ~arg2.well-based, result.well-based]
status: lean
lean: TopologyByExample.CocountableOrdinals.wellBased_product
lean_proof: "⟨fun _ _ ↦ TopologyByExample.CocountableOrdinals.wellBased_product, fun _ _ ↦ TopologyByExample.CocountableOrdinals.wellBased_product_left⟩"
---
## Statement

The [product](../operators/product.md) of a [well-based](../properties/well-based.md)
space and an [indiscrete](../properties/indiscrete.md) space, in either
order, is well-based.

## Proof

Let $Y$ be indiscrete. Every open set in $X\times Y$ is the inverse
image of an open set in $X$ under the projection. Thus a neighbourhood
base at $x$ pulls back to a neighbourhood base at $(x,y)$. A decreasing
family indexed by a well-order stays decreasing under inverse image.
The same argument applies to the other projection. $\blacksquare$
