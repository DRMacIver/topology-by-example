---
name: 'Products of countable clopen algebras with one compact factor'
kind: transfer
operator: product
lean_universe: shared
clauses:
  - [~arg1.countably-many-clopen-sets, ~arg2.countably-many-clopen-sets, ~arg2.compact, result.countably-many-clopen-sets]
exchange: true
status: lean
lean: TopologyByExample.Cardinals.countable_clopens_prod
lean_proof: "fun _ _ _ ↦ TopologyByExample.Cardinals.countable_clopens_prod"
---
## Statement

Suppose $X$ and $Y$ have [countably many clopen sets](../properties/countably-many-clopen-sets.md).
If $Y$ is [compact](../properties/compact.md), then $X\times Y$ has
countably many clopen sets.
The same holds with the factors exchanged.

## Proof

Every locally constant map on $X$ has
[finite range](countable-clopens-locally-constant-finite.md).
Thus each clopen set in the product is a
[finite union of clopen rectangles](compact-factor-finite-clopen-rectangles.md).
Countably many rectangles have only countably many finite unions. $\blacksquare$
