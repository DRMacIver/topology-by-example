---
name: Strong paracompactness passes from closed-point wedges to both summands
kind: transfer
operator: wedge
lean_universe: shared
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.strongly-paracompact, arg1.strongly-paracompact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.strongly-paracompact, arg2.strongly-paracompact]
status: lean
lean: TopologyByExample.RefinementRetracts.strong
lean_proof: "⟨fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.RefinementRetracts.Stable.summands TopologyByExample.RefinementRetracts.strong h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.RefinementRetracts.Stable.summands TopologyByExample.RefinementRetracts.strong h).2⟩"
---
## Statement

Suppose $X$ and $Y$ each have a [closed point](../properties/has-closed-point.md).
If their [wedge](../operators/wedge.md) is [strongly paracompact](../properties/strongly-paracompact.md), then both summands are strongly paracompact.

## Proof

The identity on $X$ and the constant map on $Y$ with value the chosen point of $X$
agree at the glued point. They induce a continuous retraction onto $X$ by the
quotient topology. Exchanging $X$ and $Y$ gives the second retraction.
Apply [preservation under retracts](product-strongly-paracompact-reflection.md) to each.
$\blacksquare$
