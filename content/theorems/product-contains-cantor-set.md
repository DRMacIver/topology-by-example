---
name: Cantor sets from product factors
kind: transfer
operator: product
clauses:
  - [~arg1.contains-cantor-set, result.contains-cantor-set]
exchange: true
lean_proof: >-
  fun h ↦ TopologyByExample.ContainsCantorSet.prod h
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.ContainsCantorSet.prod
---
## Statement

If $X$ [contains a Cantor set](../properties/contains-cantor-set.md) and $Y$ is nonempty, the
[product](../operators/product.md) $X\times Y$ contains a Cantor set.
The same holds with the factors exchanged.

## Proof

Fixing a point of $Y$ embeds $X$ in the product. $\blacksquare$
