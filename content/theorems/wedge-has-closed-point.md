---
name: Closed-point wedges have a closed point
kind: transfer
operator: wedge
clauses:
  - [result.has-closed-point]
status: lean
lean: TopologyByExample.ClosedPointWedge.hasClosedPoint
---
## Statement

The [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ always
[has a closed point](../properties/has-closed-point.md).

## Proof

When both summands have closed points, the glued point is closed because its
preimages in $X$ and $Y$ are the chosen closed basepoints; otherwise the
fallback space is a single point, which is closed.
