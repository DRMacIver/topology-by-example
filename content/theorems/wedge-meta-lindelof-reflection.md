---
name: Meta-Lindelöfness passes from closed-point wedges to both summands
kind: transfer
operator: wedge
lean_universe: shared
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.meta-lindelof, arg1.meta-lindelof]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.meta-lindelof, arg2.meta-lindelof]
status: lean
lean: TopologyByExample.RefinementRetracts.metaL
lean_proof: "⟨fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.RefinementRetracts.Stable.summands TopologyByExample.RefinementRetracts.metaL h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.RefinementRetracts.Stable.summands TopologyByExample.RefinementRetracts.metaL h).2⟩"
---
## Statement

Suppose $X$ and $Y$ each have a [closed point](../properties/has-closed-point.md).
If their [wedge](../operators/wedge.md) is [meta-Lindelöf](../properties/meta-lindelof.md), then both summands are meta-Lindelöf.

## Proof

The identity on $X$ and the constant map on $Y$ with value the chosen point of $X$
agree at the glued point. They induce a continuous retraction onto $X$ by the
quotient topology. Exchanging $X$ and $Y$ gives the second retraction.
Apply [preservation under retracts](product-meta-lindelof-reflection.md) to each.
$\blacksquare$
