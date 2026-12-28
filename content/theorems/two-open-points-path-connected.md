---
name: Paths after adjoining two isolated points
kind: transfer
operator: two-open-points
conditions: [arg1.nonempty]
clauses:
  - [result.path-connected]
status: lean
lean: TopologyByExample.TwoOpenPoints.pathPreconnected
---
## Statement

The [extension by two isolated points](../operators/two-open-points.md)
of every nonempty space is [path connected](../properties/path-connected.md).

## Proof

From each original point $x$ there is a path to each added point
$b$, taking the value $x$ at time zero and $b$ at all positive times.
It is continuous since every neighbourhood of $x$ contains $b$.
Concatenating such paths and their reverses joins any two points.
$\blacksquare$
