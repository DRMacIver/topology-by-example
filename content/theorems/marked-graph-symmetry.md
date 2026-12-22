---
name: A finite test for homeomorphism fixed points on marked graphs
kind: general
concerns:
  properties: [homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.MarkedGraph.homeomorphismFixedPointProperty_iff
---
## Statement

Let $G$ be a finite multigraph with an edge. Mark a set of vertices
including every vertex of degree zero or two, counting loops twice.
Keep the ordinary open sets missing the marks or having countable
complement.

The [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
holds exactly when each automorphism of the marked graph fixes a
vertex or carries an edge to itself. An automorphism permutes vertices
and edges, preserving marks and incidence in both directions.

## Proof

By [recognition and lifting](marked-graph-recognition.md), a homeomorphism
induces an automorphism of the marked multigraph. A fixed vertex
suffices. If an edge is invariant, a loop has its endpoint fixed,
and a nonloop gives an ordinary continuous self-map of a closed interval,
which has a fixed point by the intermediate value theorem.

Conversely, an automorphism moving every vertex and every edge lifts
to a homeomorphism. This lift has no fixed points since it carries each
open edge to a different open edge and moves every vertex. $\blacksquare$
