---
name: The product of a locally 1-Euclidean space and a space locally modelled on the half-line has two-dimensional half-space charts
kind: transfer
operator: product
clauses:
  - [~arg1.locally-one-euclidean, ~arg2.locally-half-line, result.locally-n-euclidean-half-space]
exchange: true
status: lean
lean: TopologyByExample.LocalModels.prod_half
---
## Statement

The product of a locally 1-Euclidean space and a space locally modelled on the half-line has two-dimensional half-space charts.

The same holds with the two factors exchanged.

## Proof

Take products of charts. The resulting coordinate pairs range over open subsets of $\mathbb R\times[0,\infty)$.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
