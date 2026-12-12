---
name: The product of two locally 1-Euclidean spaces is locally 2-Euclidean
kind: transfer
operator: product
clauses:
  - [~arg1.locally-one-euclidean, ~arg2.locally-one-euclidean, result.locally-n-euclidean]
status: lean
lean: TopologyByExample.LocalModels.prod_line
---
## Statement

The product of two locally 1-Euclidean spaces is locally 2-Euclidean.

## Proof

The product of two open chart domains is open. The pair of coordinates maps this product homeomorphically onto an open subset of $\mathbb R^2$. $\blacksquare$
