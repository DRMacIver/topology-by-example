---
name: Closed-point wedges mixing a crowded locally compact Hausdorff summand with a nowhere locally compact summand are not homogeneous
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.t2, ~arg1.locally-compact, arg1.has-isolated-point, ~arg2.nowhere-locally-compact, ~result.homogeneous]
status: lean
lean: TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_lc_crowded_nlc
lean_proof: "fun hX hY ht2 hlc hnlc hhom ↦ by let := hX; let := hY; let := ht2; let := hlc; let := hnlc; exact Classical.byContradiction fun hno ↦ TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_lc_crowded_nlc hno hhom"
---
## Statement

If $X$ is [Hausdorff](../properties/t2.md), [locally compact](../properties/locally-compact.md), and has no [isolated point](../properties/has-isolated-point.md), $Y$ is [nowhere locally compact](../properties/nowhere-locally-compact.md), and both [have closed points](../properties/has-closed-point.md), then $X \vee Y$ is not [homogeneous](../properties/homogeneous.md).

## Proof

Points of $X$ away from the glued point have compact neighbourhoods whereas the glued point does not. $\blacksquare$
