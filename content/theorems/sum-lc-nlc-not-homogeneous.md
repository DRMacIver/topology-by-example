---
name: Disjoint sum of nonempty locally compact and nowhere locally compact spaces is not homogeneous
kind: transfer
operator: sum
clauses:
- - ~arg1.locally-compact
  - ~arg2.nowhere-locally-compact
  - ~result.homogeneous
conditions:
- arg1.nonempty
- arg2.nonempty
status: lean
lean: TopologyByExample.PolishSpaces.sum_not_homogeneous_of_locallyCompact_nowhereLocallyCompact
lean_proof: fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_not_homogeneous_of_locallyCompact_nowhereLocallyCompact
---
## Statement

If $X$ and $Y$ are nonempty with $X$ [locally compact](../properties/locally-compact.md) and $Y$ [nowhere locally compact](../properties/nowhere-locally-compact.md), then $X \sqcup Y$ is not [homogeneous](../properties/homogeneous.md).

## Proof

No autohomeomorphism can send a point of $X$, which has a compact neighbourhood, to a point of $Y$, which does not. $\blacksquare$
