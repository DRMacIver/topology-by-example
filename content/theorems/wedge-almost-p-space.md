---
name: Wedges of two almost P-spaces
kind: transfer
operator: wedge
clauses:
  - [~arg1.almost-p-space, ~arg2.almost-p-space, result.almost-p-space]
status: lean
lean: TopologyByExample.ClosedPointWedge.almostP
---
## Statement

The [closed-point wedge](../operators/wedge.md) of two
[almost P-spaces](../properties/almost-p-space.md) is an almost P-space.

## Proof

Take a nonempty $G_\delta$ set $G$ in the wedge. Its traces on
the two summands are $G_\delta$ sets. Each nonempty trace has
nonempty interior in its summand. If such an interior misses the
gluing point then it is open in the wedge and contained in $G$.

Otherwise one interior contains the gluing point. Then both traces
are nonempty and both interiors contain this point, so their union
is a nonempty open subset of the wedge contained in $G$.
The one-point convention when a closed point is unavailable also
gives an almost P-space. $\blacksquare$

The argument works for arbitrary gluing points.
