---
name: Small diagonals pass to product factors
kind: transfer
operator: product
clauses:
  - [~result.small-diagonal, arg1.small-diagonal]
exchange: true
lean_proof: >-
  fun h ↦ TopologyByExample.SmallDiagonal.of_prod h
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.SmallDiagonal.of_prod
---
## Statement

If the [product](../operators/product.md) $X\times Y$ has a [small diagonal](../properties/small-diagonal.md)
and $Y$ is nonempty, then $X$ has a small diagonal.
The same holds with the factors exchanged.

## Proof

Fixing one point of $Y$ gives a
[continuous injection](small-diagonal-injections.md) of $X$ into the product. $\blacksquare$
