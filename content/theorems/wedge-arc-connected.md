---
name: Arc connectedness of closed-point wedges
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.arc-connected, ~arg2.arc-connected, result.arc-connected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.arc-connected, arg1.arc-connected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.arc-connected, arg2.arc-connected]
status: lean
lean: TopologyByExample.ClosedPointWedge.arcConnectedSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.arcConnectedSpace_iff.mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.arcConnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.arcConnectedSpace_iff.mp h).2⟩"
---
## Statement

Suppose $X$ and $Y$ each have a [closed point](../properties/has-closed-point.md).
Their [wedge](../operators/wedge.md) is [arc connected](../properties/arc-connected.md)
if and only if both summands are arc connected.

## Proof

*From the summands to the wedge.* Write $p$ for the common point.
Two distinct points of one summand are already joined by an arc there.
For points on opposite sides, concatenate arcs from the first point to
$p$ and from $p$ to the second point. Their images meet only at $p$.
Each image is closed in the union of the images, being the intersection
of that union with a closed summand. The inverse parametrisations, rescaled
to the two halves of the interval, therefore paste to a continuous inverse.

*From the wedge to the summands.* An arc with both endpoints in $X$
stays in $X$. If it meets $Y\setminus\{p\}$ at time $t$, it must pass
through $p$ both before and after $t$, since deleting $p$ separates the
two punctured summands. This contradicts injectivity. Thus any two distinct
points of $X$ can be joined in $X$. Exchanging the roles of $X$ and $Y$
gives the same for $Y$. $\blacksquare$
