---
name: Lindelöf deleted squares of products
kind: transfer
operator: product
clauses:
  - [~arg1.lindelof-deleted-square, ~arg2.lindelof-deleted-square, ~arg1.productively-lindelof, ~arg2.productively-lindelof, result.lindelof-deleted-square]
  - [~result.lindelof-deleted-square, ~arg2.has-closed-point, arg1.lindelof-deleted-square]
exchange: true
lean_proof: >-
  ⟨TopologyByExample.LindelofDeletedSquare.prod,
  fun h _ ↦ TopologyByExample.LindelofDeletedSquare.of_prod h⟩
status: lean
lean: TopologyByExample.LindelofDeletedSquare.prod
---
## Statement

If $X,Y$ are [productively Lindelöf](../properties/productively-lindelof.md) with [Lindelöf deleted squares](../properties/lindelof-deleted-square.md), the [product](../operators/product.md)
$X\times Y$ has a Lindelöf deleted square.
Conversely, if $X\times Y$ has a Lindelöf deleted square and $Y$
[has a closed point](../properties/has-closed-point.md), then $X$ has a
Lindelöf deleted square.
The same holds with the factors exchanged.

## Proof

Pairs differing in their $X$ coordinates form the product of the
deleted square of $X$ with $Y^2$, up to reordering. This is Lindelöf since
$Y^2$ is [productively Lindelöf](product-productively-lindelof.md).
The same applies to pairs differing in their $Y$ coordinates. The union
of the two sets is the deleted square of the product.

For the converse let $y$ be a closed point. Then $X\times\{y\}$ is a
[closed copy](lindelof-deleted-square-closed-embeddings.md) of $X$. $\blacksquare$
