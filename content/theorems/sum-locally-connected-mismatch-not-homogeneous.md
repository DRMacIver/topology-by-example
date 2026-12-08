---
name: Disjoint sum of a locally connected and a non-locally-connected space is not homogeneous
kind: transfer
operator: sum
clauses:
- - ~arg1.locally-connected
  - arg2.locally-connected
  - ~result.homogeneous
- - arg1.locally-connected
  - ~arg2.locally-connected
  - ~result.homogeneous
conditions:
- arg1.nonempty
- arg2.nonempty
status: lean
lean: TopologyByExample.PolishSpaces.sum_not_homogeneous_of_locallyConnected_not_locallyConnected
lean_proof: ⟨fun h1 h2 ↦ by let := h1; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_locallyConnected_not_locallyConnected hY h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_not_locallyConnected_locallyConnected hX h2⟩
---
## Statement

If $X$ and $Y$ are nonempty and exactly one of them is [locally connected](../properties/locally-connected.md), then $X \sqcup Y$ is not [homogeneous](../properties/homogeneous.md).

## Proof

Local connectedness at a point is preserved by autohomeomorphisms, so if the sum were homogeneous then local connectedness on one nonempty clopen summand would force local connectedness on the other. $\blacksquare$
