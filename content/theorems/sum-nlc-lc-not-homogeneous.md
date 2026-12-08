---
name: Disjoint sum of nonempty nowhere locally compact and locally compact spaces is not homogeneous
kind: transfer
operator: sum
clauses:
- - ~arg1.nowhere-locally-compact
  - ~arg2.locally-compact
  - ~result.homogeneous
conditions:
- arg1.nonempty
- arg2.nonempty
status: lean
lean: TopologyByExample.PolishSpaces.sum_not_homogeneous_of_nowhereLocallyCompact_locallyCompact
lean_proof: fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_not_homogeneous_of_nowhereLocallyCompact_locallyCompact
---
## Statement

If $X$ and $Y$ are nonempty with $X$ [nowhere locally compact](../properties/nowhere-locally-compact.md) and $Y$ [locally compact](../properties/locally-compact.md), then $X \sqcup Y$ is not [homogeneous](../properties/homogeneous.md).

## Proof

No autohomeomorphism can send a point of $Y$, which has a compact neighbourhood, to a point of $X$, which does not. $\blacksquare$
