---
name: Closed-point wedges mixing locally compact and nowhere locally compact summands are not homogeneous
kind: transfer
operator: wedge
conditions:
  - arg1.nontrivial
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.t2, ~arg1.locally-compact, ~arg2.nowhere-locally-compact, ~result.homogeneous]
status: lean
lean: TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_locallyCompact_nowhereLocallyCompact
lean_proof: "fun hX hY ht2 hlc hnlc ↦ by let := hX; let := hY; let := ht2; let := hlc; let := hnlc; exact TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_locallyCompact_nowhereLocallyCompact"
---
## Statement

If $X$ is nontrivial, [Hausdorff](../properties/t2.md), and [locally compact](../properties/locally-compact.md) while $Y$ is [nowhere locally compact](../properties/nowhere-locally-compact.md) and both [have closed points](../properties/has-closed-point.md), then $X \vee Y$ is not [homogeneous](../properties/homogeneous.md).

## Proof

Points of $X \setminus \{x_0\}$ admit compact neighbourhoods in $X \vee Y$, whereas the glued point does not. $\blacksquare$
