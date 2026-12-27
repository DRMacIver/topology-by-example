---
name: Compact subsets of product factors
kind: transfer
operator: product
clauses:
  - [~result.compact-sets-countable, arg1.compact-sets-countable]
exchange: true
lean_proof: >-
  fun h ↦ TopologyByExample.CompactSetsCountable.of_prod h
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.CompactSetsCountable.of_prod
---
## Statement

If $Y$ is nonempty and the [product](../operators/product.md)
$X\times Y$ has [only countable compact subsets](../properties/compact-sets-countable.md), then so does $X$.
The same holds with the factors exchanged.

## Proof

Fix a point in $Y$ to embed $X$ in the product.
Apply [inheritance by subspaces](compact-sets-countable-countable-fibres.md). $\blacksquare$
