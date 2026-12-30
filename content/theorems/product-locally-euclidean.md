---
name: Products preserve local Euclidean charts
kind: transfer
operator: product
clauses:
  - [~arg1.locally-euclidean, ~arg2.locally-euclidean, result.locally-euclidean]
status: lean
lean: TopologyByExample.BoundaryGerms.prod_variable
lean_proof: TopologyByExample.BoundaryGerms.prod_variable (b := false)
---
## Statement

The product of two [locally Euclidean](../properties/locally-euclidean.md)
spaces is locally Euclidean, allowing dimensions to vary.

## Proof

At a pair of points take the product of the two local charts.
The resulting coordinates identify an open neighbourhood of
the pair with an open subset of a Euclidean space of dimension
the sum of the two chart dimensions. $\blacksquare$
