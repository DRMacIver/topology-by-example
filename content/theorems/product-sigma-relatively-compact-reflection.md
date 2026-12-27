---
name: σ-relative compactness passes to product factors
kind: transfer
operator: product
clauses:
  - [~result.sigma-relatively-compact, arg1.sigma-relatively-compact]
exchange: true
lean_proof: >-
  fun _ ↦ TopologyByExample.CoverGames.SigmaRelative.image (f := (Prod.fst : X × Y → X)) continuous_fst Prod.fst_surjective
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.CoverGames.SigmaRelative.image
---
## Statement

If $Y$ is nonempty and the [product](../operators/product.md)
$X\times Y$ is [σ-relatively compact](../properties/sigma-relatively-compact.md), then $X$ is σ-relatively compact.
The same holds with the factors exchanged.

## Proof

Projection gives a [continuous surjection](sigma-relatively-compact-images.md)
onto $X$. $\blacksquare$
