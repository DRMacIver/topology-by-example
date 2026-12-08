---
name: Nowhere local compactness and fixed-point failure of countable powers
kind: transfer
operator: countable-power
clauses:
- - arg1.compact
  - result.nowhere-locally-compact
- - ~result.fixed-point-property
  - arg1.fixed-point-property
status: lean
lean: TopologyByExample.PolishSpaces.piNat_nowhereLocallyCompact
lean_proof: ⟨(Classical.em (CompactSpace X)).imp id fun h ↦ TopologyByExample.PolishSpaces.piNat_nowhereLocallyCompact h, fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.piNat_not_fixedPointProperty hX h⟩
---
## Statement

If $X$ is not [compact](../properties/compact.md), then $X^{\mathbb{N}}$ is [nowhere locally compact](../properties/nowhere-locally-compact.md); and if $X^{\mathbb{N}}$ has the [fixed-point property](../properties/fixed-point-property.md), then $X$ has the fixed-point property.

## Proof

Any basic open neighbourhood in $X^{\mathbb{N}}$ projects onto all of $X$ in all but finitely many coordinates, so it cannot lie inside a compact set unless $X$ is compact. A fixed-point-free self-map of $X$ acts coordinatewise without fixed points on $X^{\mathbb{N}}$. $\blacksquare$
