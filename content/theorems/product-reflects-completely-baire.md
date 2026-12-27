---
name: Complete Baireness passes to factors
kind: transfer
operator: product
clauses:
  - [~result.completely-baire, arg1.completely-baire]
exchange: true
lean_proof: >-
  fun h ↦ TopologyByExample.CompletelyBaire.of_prod h
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.CompletelyBaire.of_prod
---
## Statement

If $Y$ is nonempty and the [product](../operators/product.md) $X\times Y$ is
[completely Baire](../properties/completely-baire.md), then so is $X$.
The same holds with the factors exchanged.

## Proof

Projection onto $X$ is an [open continuous surjection](completely-baire-open-images.md). $\blacksquare$
