---
name: 'Countability of the clopen algebra with a connected factor'
kind: transfer
operator: product
clauses:
  - [~arg1.countably-many-clopen-sets, ~arg2.connected, result.countably-many-clopen-sets]
exchange: true
status: lean
lean: TopologyByExample.CountablyManyClopenSets.prod_connected
lean_proof: "fun _ _ ↦ TopologyByExample.CountablyManyClopenSets.prod_connected"
---
## Statement

If $X$ has [countably many clopen sets](../properties/countably-many-clopen-sets.md)
and $Y$ is [connected](../properties/connected.md), then $X\times Y$
has countably many clopen sets.
The same holds with the factors exchanged.

## Proof

There is [at most one component to test](product-finite-components-countable-clopens.md)
in $Y$. $\blacksquare$
