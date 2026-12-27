---
name: 'Counting clopen sets in a factor of a product'
kind: transfer
operator: product
clauses:
  - [~result.countably-many-clopen-sets, arg1.countably-many-clopen-sets]
conditions: [arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.CountablyManyClopenSets.of_prod
lean_proof: >-
  fun h ↦ TopologyByExample.CountablyManyClopenSets.of_prod (Y := Y)
---
## Statement

Suppose $Y$ is nonempty. If $X\times Y$ has
[countably many clopen sets](../properties/countably-many-clopen-sets.md), so does $X$.
The same holds with the factors exchanged.

## Proof

Projection onto $X$ is a
[continuous surjection](countable-clopen-sets-continuous-images.md),
so inverse image embeds the family of clopen sets of $X$ in that of
the product. $\blacksquare$
