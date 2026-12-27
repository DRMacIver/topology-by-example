---
name: 'Counting open sets in a factor of a product'
kind: transfer
operator: product
clauses:
  - [~result.countably-many-open-sets, arg1.countably-many-open-sets]
conditions: [arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.CountablyManyOpenSets.of_prod
lean_proof: >-
  fun h ↦ TopologyByExample.CountablyManyOpenSets.of_prod (Y := Y)
---
## Statement

Suppose $Y$ is nonempty. If $X\times Y$ has
[countably many open sets](../properties/countably-many-open-sets.md), so does $X$.
The same holds with the factors exchanged.

## Proof

Projection onto $X$ is a
[continuous surjection](countable-open-sets-continuous-images.md),
so inverse image embeds the family of open sets of $X$ in that of
the product. $\blacksquare$
