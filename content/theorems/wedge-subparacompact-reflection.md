---
name: Subparacompactness passes from closed-point wedges to both summands
kind: transfer
operator: wedge
lean_universe: shared
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.subparacompact, arg1.subparacompact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.subparacompact, arg2.subparacompact]
status: lean
lean: TopologyByExample.RefinementRetracts.subpara
lean_proof: "⟨fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.RefinementRetracts.Stable.summands TopologyByExample.RefinementRetracts.subpara h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.RefinementRetracts.Stable.summands TopologyByExample.RefinementRetracts.subpara h).2⟩"
---
## Statement

Suppose $X$ and $Y$ each have a [closed point](../properties/has-closed-point.md).
If their [wedge](../operators/wedge.md) is [subparacompact](../properties/subparacompact.md), then both summands are subparacompact.

## Proof

The identity on $X$ and the constant map on $Y$ with value the chosen point of $X$
agree at the glued point. They induce a continuous retraction onto $X$ by the
quotient topology. Exchanging $X$ and $Y$ gives the second retraction.
Apply [preservation under retracts](product-subparacompact-reflection.md) to each.
$\blacksquare$
