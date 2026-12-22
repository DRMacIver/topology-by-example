---
name: Marking the two ends of a bridge forces fixed points
kind: general
concerns:
  properties: [fixed-point-property]
status: lean
lean: TopologyByExample.MarkedGraph.fixedPointProperty_of_bridge
---
## Statement

In a finite multigraph without isolated vertices, choose an edge whose
ends cannot be joined by a walk avoiding that edge. Mark just these
ends. Keep the ordinary open sets missing the marks or having countable
complement. The result has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

A continuous self-map moving all points would interchange the marks.
Indeed, by the [map criterion](marked-coarsening-maps.md) the map is
ordinarily continuous, and a mark landing outside the marks gives a
cocountable fibre. This fibre is closed in the ordinary topology, and
its complement is empty since any nonempty ordinary open set contains
a nondegenerate arc. A constant map has a fixed point.

Now apply the [moving cut argument](marked-graph-extensions.md) on the
chosen edge. Its image path would join the two ends in reverse order
while avoiding the simultaneously traversed point of the edge. This
forces the ends to be joined by a walk avoiding the edge, a contradiction.
$\blacksquare$
