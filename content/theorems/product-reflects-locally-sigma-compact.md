---
name: "Local σ-compactness on the factors of a product"
kind: transfer
operator: product
lean_universe: shared
clauses:
  - [~result.locally-sigma-compact, arg1.locally-sigma-compact]
conditions: [arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.LocallySigmaCompactSpace.of_prod_left
lean_proof: "fun h ↦ TopologyByExample.LocallySigmaCompactSpace.of_prod_left (Y := Y)"
---
## Statement

Suppose $Y$ is nonempty. If the [product](../operators/product.md) $X\times Y$
is [locally σ-compact](../properties/locally-sigma-compact.md), then $X$ is [locally σ-compact](../properties/locally-sigma-compact.md).
The same holds with the factors exchanged.

## Proof

The first projection is a [continuous open surjection](open-image-locally-sigma-compact.md)
when $Y$ is nonempty. $\blacksquare$
