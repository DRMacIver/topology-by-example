---
name: Closed-point wedges of strong Choquet spaces
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.strongly-choquet, ~arg2.strongly-choquet, result.strongly-choquet]
status: lean
lean: TopologyByExample.ClosedPointWedge.stronglyChoquet
lean_proof: "fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.stronglyChoquet"
---
## Statement

If $X$ and $Y$ are [strong Choquet](../properties/strongly-choquet.md)
spaces and each [has a closed point](../properties/has-closed-point.md),
then their [closed-point wedge](../operators/wedge.md) is strong Choquet.

## Proof

Each summand is a closed retract of the wedge. Fix a winning strategy
on each summand. When the first player marks a point in a summand,
restrict the marked neighbourhood to that summand, consult its strategy
and pull the reply back along the retraction. When the mark is outside
a summand, use the open complement of that summand instead. Intersect
both responses with the current neighbourhood to obtain a legal reply.

Once a mark is outside a summand, all subsequent moves miss it.
Since the two summands cover the wedge, one of them contains every mark.
The traces on that summand form a legal play against its winning strategy.
The resulting common point belongs to all the original neighbourhoods.
$\blacksquare$
