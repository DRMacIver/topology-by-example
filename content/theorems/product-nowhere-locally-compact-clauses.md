---
name: Nowhere local compactness of a product
kind: transfer
operator: product
clauses:
- - ~arg1.nowhere-locally-compact
  - result.nowhere-locally-compact
- - ~arg2.nowhere-locally-compact
  - result.nowhere-locally-compact
- - arg1.nowhere-locally-compact
  - arg2.nowhere-locally-compact
  - ~result.nowhere-locally-compact
status: lean
lean: TopologyByExample.PolishSpaces.prod_nowhereLocallyCompact_of_left
lean_proof: ⟨fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.prod_nowhereLocallyCompact_of_left, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.prod_nowhereLocallyCompact_of_right, fun h ↦ (Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).imp id fun hX ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_nowhereLocallyCompact_of_not hX hY h⟩
---
## Statement

The [product](../operators/product.md) $X \times Y$ is [nowhere locally compact](../properties/nowhere-locally-compact.md) if and only if at least one of $X$ or $Y$ is nowhere locally compact.

## Proof

A product of compact neighbourhoods is a compact neighbourhood in $X \times Y$, and conversely the projections of a compact neighbourhood in $X \times Y$ contain compact neighbourhoods in both factors. $\blacksquare$
