---
name: Disjoint sum with mismatched local compactness or total disconnectedness is not homogeneous
kind: transfer
operator: sum
clauses:
- - ~arg1.locally-compact
  - arg2.locally-compact
  - ~result.homogeneous
- - arg1.locally-compact
  - ~arg2.locally-compact
  - ~result.homogeneous
- - ~arg1.totally-disconnected
  - arg2.totally-disconnected
  - ~result.homogeneous
- - arg1.totally-disconnected
  - ~arg2.totally-disconnected
  - ~result.homogeneous
conditions:
- arg1.nonempty
- arg2.nonempty
status: lean
lean: TopologyByExample.PolishSpaces.sum_not_homogeneous_of_locallyCompact_not_locallyCompact
lean_proof: ⟨fun h1 h2 ↦ by let := h1; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_locallyCompact_not_locallyCompact hY h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_not_locallyCompact_locallyCompact hX h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_totallyDisconnected_not_totallyDisconnected hY h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_not_totallyDisconnected_totallyDisconnected hX h2⟩
---
## Statement

If $X$ and $Y$ are nonempty and disagree on [local compactness](../properties/locally-compact.md) or on [total disconnectedness](../properties/totally-disconnected.md), then $X \sqcup Y$ is not [homogeneous](../properties/homogeneous.md).

## Proof

Both local compactness at a point and having a singleton connected component are preserved by autohomeomorphisms; if one nonempty clopen summand has the property everywhere and the other does not, no autohomeomorphism can move points between them. $\blacksquare$
