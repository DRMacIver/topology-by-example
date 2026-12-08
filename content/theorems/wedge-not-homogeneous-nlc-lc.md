---
name: Closed-point wedges mixing nowhere locally compact and locally compact summands are not homogeneous
kind: transfer
operator: wedge
conditions:
  - arg2.nontrivial
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.nowhere-locally-compact, ~arg2.t2, ~arg2.locally-compact, ~result.homogeneous]
status: lean
lean: TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_nowhereLocallyCompact_locallyCompact
lean_proof: "fun hX hY hnlc ht2 hlc ↦ by let := hX; let := hY; let := hnlc; let := ht2; let := hlc; exact TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_nowhereLocallyCompact_locallyCompact"
---
## Statement

If $X$ is [nowhere locally compact](../properties/nowhere-locally-compact.md) while $Y$ is nontrivial, [Hausdorff](../properties/t2.md), and [locally compact](../properties/locally-compact.md) and both [have closed points](../properties/has-closed-point.md), then $X \vee Y$ is not [homogeneous](../properties/homogeneous.md).

## Proof

Points of $Y \setminus \{y_0\}$ admit compact neighbourhoods in $X \vee Y$, whereas the glued point does not. $\blacksquare$
