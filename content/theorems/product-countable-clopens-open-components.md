---
name: 'Countability of the clopen algebra with open components in one factor'
kind: transfer
operator: product
clauses:
  - [~arg1.countably-many-clopen-sets, ~arg2.countably-many-clopen-sets, ~arg2.open-components, result.countably-many-clopen-sets]
exchange: true
status: lean
lean: TopologyByExample.CountablyManyClopenSets.prod_open_components
lean_proof: >-
  fun _ _ h ↦ TopologyByExample.CountablyManyClopenSets.prod_open_components h
---
## Statement

If $X$ and $Y$ have [countably many clopen sets](../properties/countably-many-clopen-sets.md)
and the components of $Y$ are [open](../properties/open-components.md),
then $X\times Y$ has countably many clopen sets.
The same holds with the factors exchanged.

## Proof

The space $Y$ has [finitely many components](countable-clopens-open-components-finite.md),
so [finitely many sections](product-finite-components-countable-clopens.md) suffice. $\blacksquare$
