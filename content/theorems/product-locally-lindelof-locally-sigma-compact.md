---
name: "The local Lindelöf property with local σ-compactness in the other factor"
kind: transfer
operator: product
lean_universe: shared
clauses:
  - [~arg1.locally-lindelof, ~arg2.locally-sigma-compact, result.locally-lindelof]
exchange: true
status: lean
lean: TopologyByExample.LocallyLindelofSpace.prod
lean_proof: "fun h k ↦ TopologyByExample.LocallyLindelofSpace.prod"
---
## Statement

If $X$ is [locally Lindelöf](../properties/locally-lindelof.md) and $Y$ is [locally σ-compact](../properties/locally-sigma-compact.md), then
the [product](../operators/product.md) is [locally Lindelöf](../properties/locally-lindelof.md).
The same holds with the factors exchanged.

## Proof

Take a Lindelöf neighbourhood of the first coordinate and a σ-compact
neighbourhood of the second. The product of these neighbourhoods is a
countable union of products of a Lindelöf space with a compact space.
Each such product is Lindelöf, so the union is Lindelöf. $\blacksquare$
