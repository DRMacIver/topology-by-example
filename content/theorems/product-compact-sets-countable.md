---
name: Countable compact subsets in products
kind: transfer
operator: product
clauses:
  - [~arg1.compact-sets-countable, ~arg2.compact-sets-countable, result.compact-sets-countable]
lean_proof: >-
  fun h k ↦ TopologyByExample.CompactSetsCountable.prod h k
status: lean
lean: TopologyByExample.CompactSetsCountable.prod
---
## Statement

If $X$ and $Y$ have [only countable compact subsets](../properties/compact-sets-countable.md), so does their [product](../operators/product.md).

## Proof

A compact subset is contained in the product of its projections.
Each projection is compact and hence countable. $\blacksquare$
