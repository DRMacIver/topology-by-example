---
name: Productively Lindelöf factors preserve Lindelöf squares
kind: transfer
operator: product
clauses:
  - [~arg1.productively-lindelof, ~arg2.lindelof-square, result.lindelof-square]
exchange: true
lean_proof: >-
  TopologyByExample.ProductivelyLindelof.prod_square
status: lean
lean: TopologyByExample.ProductivelyLindelof.prod_square
---
## Statement

If $X$ is [productively Lindelöf](../properties/productively-lindelof.md) and $Y$ has a [Lindelöf square](../properties/lindelof-square.md), then $X\times Y$ has a Lindelöf square.
The same holds with the factors exchanged.

## Proof

The square is homeomorphic to $X^2\times Y^2$. Since $X^2$ is
[productively Lindelöf](product-productively-lindelof.md) and $Y^2$ is
Lindelöf, this product is Lindelöf. $\blacksquare$
