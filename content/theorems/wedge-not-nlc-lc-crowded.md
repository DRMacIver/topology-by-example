---
name: Closed-point wedges with a crowded locally compact Hausdorff summand are not nowhere locally compact
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.t2, ~arg1.locally-compact, arg1.has-isolated-point, ~result.nowhere-locally-compact]
status: lean
lean: TopologyByExample.PolishSpaces.wedge_not_nowhereLocallyCompact_of_lc_crowded_left
lean_proof: "fun hX hY ht2 hlc hnlc ↦ by let := hX; let := hY; let := ht2; let := hlc; exact Classical.byContradiction fun hno ↦ TopologyByExample.PolishSpaces.wedge_not_nowhereLocallyCompact_of_lc_crowded_left (Y := Y) hno hnlc"
---
## Statement

If $X$ is [Hausdorff](../properties/t2.md), [locally compact](../properties/locally-compact.md), and has no [isolated point](../properties/has-isolated-point.md), and both $X$ and $Y$ [have closed points](../properties/has-closed-point.md), then $X \vee Y$ is not [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

Because $X$ is crowded and nonempty, it contains a point distinct from the glued point whose compact neighbourhood inside $X \setminus \{x_0\}$ remains a compact neighbourhood in $X \vee Y$. $\blacksquare$
