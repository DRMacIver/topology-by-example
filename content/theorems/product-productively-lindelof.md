---
name: Products of productively Lindelöf spaces
kind: transfer
operator: product
clauses:
  - [~arg1.productively-lindelof, ~arg2.productively-lindelof, result.productively-lindelof]
lean_proof: >-
  TopologyByExample.ProductivelyLindelof.prod
status: lean
lean: TopologyByExample.ProductivelyLindelof.prod
---
## Statement

The [product](../operators/product.md) of two [productively Lindelöf](../properties/productively-lindelof.md) spaces is productively Lindelöf.

## Proof

Let $X,Y$ be productively Lindelöf and let $Z$ be Lindelöf.
Then $Y\times Z$ is Lindelöf, so $X\times(Y\times Z)$ is Lindelöf.
Reassociating the product proves the claim. $\blacksquare$
