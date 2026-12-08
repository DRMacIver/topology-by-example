---
name: Closed-point wedges with a nontrivial locally compact Hausdorff summand are not nowhere locally compact
kind: transfer
operator: wedge
conditions:
  - arg1.nontrivial
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.t2, ~arg1.locally-compact, ~result.nowhere-locally-compact]
status: lean
lean: TopologyByExample.PolishSpaces.wedge_not_nowhereLocallyCompact_of_locallyCompact_left
lean_proof: "fun hX hY ht2 hlc ↦ by let := hX; let := hY; let := ht2; let := hlc; exact TopologyByExample.PolishSpaces.wedge_not_nowhereLocallyCompact_of_locallyCompact_left"
---
## Statement

If $X$ is a nontrivial [Hausdorff](../properties/t2.md), [locally compact](../properties/locally-compact.md) space and both $X$ and $Y$ [have closed points](../properties/has-closed-point.md), then $X \vee Y$ is not [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

Any point of $X$ away from the glued point has a compact neighbourhood contained in the open copy of $X \setminus \{x_0\}$ inside $X \vee Y$. $\blacksquare$
