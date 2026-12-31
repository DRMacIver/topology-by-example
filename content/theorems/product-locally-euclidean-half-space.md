---
name: 'Products of two spaces with Euclidean half-space charts have Euclidean half-space charts'
kind: transfer
operator: product
clauses:
  - [~arg1.locally-euclidean-half-space, ~arg2.locally-euclidean-half-space, result.locally-euclidean-half-space]
status: lean
lean: TopologyByExample.BoundaryGerms.prod_variable
lean_proof: TopologyByExample.BoundaryGerms.prod_variable (b := true)
---
## Statement

If $X$ and $Y$ are both
[locally Euclidean half-spaces](../properties/locally-euclidean-half-space.md),
then so is their [product](../operators/product.md). The dimensions of the
charts may depend on the points.

## Proof

At the given points choose charts of dimensions $m$ and $n$.
Apply the [product chart calculation](product-locally-n-euclidean-half-space.md)
to obtain a chart of dimension $m+n$ at the pair.
The dimensions may vary with the points. $\blacksquare$
