---
name: Local arc connectedness of closed-point wedges
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.locally-arc-connected, ~arg2.locally-arc-connected, result.locally-arc-connected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.locally-arc-connected, arg1.locally-arc-connected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.locally-arc-connected, arg2.locally-arc-connected]
status: lean
lean: TopologyByExample.ClosedPointWedge.locallyArcConnectedSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.locallyArcConnectedSpace_iff.mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyArcConnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyArcConnectedSpace_iff.mp h).2⟩"
---
## Statement

Suppose $X$ and $Y$ each have a [closed point](../properties/has-closed-point.md).
Their [wedge](../operators/wedge.md) is
[locally arc connected](../properties/locally-arc-connected.md) if and only
if both summands are locally arc connected.

## Proof

Away from the common point $p$ the punctured summands are open in the
wedge, so only $p$ needs consideration.

*From the summands to the wedge.* Given an open neighbourhood of $p$,
choose an arc connected open neighbourhood of $p$ inside its trace on
each summand. Their union is open by the quotient topology and arc
connected by [concatenation at the common point](wedge-arc-connected.md).

*From the wedge to the summands.* Extend any open neighbourhood of $p$
in $X$ to an open set in the wedge by adjoining $Y$. Inside it choose an
arc connected open neighbourhood of $p$. Its trace on $X$ is arc connected
because [arcs between points of one summand stay there](wedge-arc-connected.md).
Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
