---
name: A closed point cannot cut a space with a generic point
kind: general
concerns: {properties: [has-generic-point, has-closed-point, has-cut-point, subsingleton]}
status: lean
lean: TopologyByExample.HasGenericPoint.closed_not_cut
---
## Statement

In a space with at least two points and a
[generic point](../properties/has-generic-point.md), the complement
of every [closed point](../properties/has-closed-point.md) is connected.

## Proof

The generic point cannot itself be closed, since its closure is
the whole space. It belongs to every nonempty relatively open set
in the complement of the closed point, precluding a separation.
$\blacksquare$
