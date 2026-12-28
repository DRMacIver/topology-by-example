---
name: A wedge of two cut-point spaces is a cut-point space
kind: transfer
operator: wedge
rule: all-implies
property: cut-point-space
status: lean
lean: TopologyByExample.ClosedPointWedge.cutPointSpace
---
## Statement

The [closed-point wedge](../operators/wedge.md) of two
[cut-point spaces](../properties/cut-point-space.md) is a cut-point space.

## Proof

Both spaces [have closed points](cut-point-space-implies-has-closed-point.md).
They are connected, and neither is a singleton, since the empty set is
preconnected. Hence the wedge is connected and
[the common point cuts it](wedge-has-cut-point.md).

Let $x$ be any other point, say in the first summand. Collapse the second
summand to the common point. This retraction maps the complement of
$x$ onto the first summand with $x$ removed. That image is disconnected,
so the complement is disconnected too. $\blacksquare$
