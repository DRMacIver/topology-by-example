---
name: Superconnectedness after adjoining two isolated points
kind: transfer
operator: two-open-points
conditions: [arg1.nonempty]
clauses:
  - [result.superconnected]
status: lean
lean: TopologyByExample.TwoOpenPoints.superconnected
---
## Statement

The [extension by two isolated points](../operators/two-open-points.md)
of every nonempty space is [superconnected](../properties/superconnected.md).

## Proof

Fix an original point $x$. Every nonempty open set meets the
added pair, while every neighbourhood of $x$ contains both added
points. Thus $x$ lies in the closure of every nonempty open set.
$\blacksquare$
