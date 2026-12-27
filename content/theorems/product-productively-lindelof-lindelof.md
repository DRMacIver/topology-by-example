---
name: Products with a productively Lindelöf factor
kind: transfer
operator: product
clauses:
  - [~arg1.productively-lindelof, ~arg2.lindelof, result.lindelof]
exchange: true
lean_proof: >-
  fun h _ ↦ TopologyByExample.ProductivelyLindelof.prod_lindelof h
status: lean
lean: TopologyByExample.ProductivelyLindelof.prod_lindelof
---
## Statement

The [product](../operators/product.md) of a [productively Lindelöf](../properties/productively-lindelof.md) space and a [Lindelöf](../properties/lindelof.md) space is Lindelöf.

## Proof

Apply the defining property of the first factor to the second. $\blacksquare$
