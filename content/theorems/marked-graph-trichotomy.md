---
name: Three fixed-point behaviours on one connected graph with two marks
kind: general
concerns:
  properties: [fixed-point-property, homeomorphism-fixed-point-property, connected, finite-dimensional, k2-space]
status: lean
lean: TopologyByExample.MarkedGraph.Double.trichotomy
---
## Statement

Join vertices $0$ and $1$ by two parallel edges and attach leaves $2$
and $3$ to $0$ and $1$ respectively. Mark two vertices and keep just
the ordinary open sets avoiding them or having countable complement.

* Marking $0,2$ gives the [fixed-point property](../properties/fixed-point-property.md).
* Marking $0,3$ gives the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
  but fails the fixed-point property.
* Marking $0,1$ fails even the homeomorphism fixed-point property.

All three spaces are compact and connected, have covering dimension two,
and agree on all continuous maps into them from compact Hausdorff spaces.

## Proof

*Marking $0,2$.* These are the ends of a [bridge](marked-graph-bridge.md).

*Marking $0,3$.* Every automorphism preserving the marks fixes $0$.
Otherwise the two parallel edges would have distinct images incident to
$3$, where there is only one edge. The [homeomorphism test](marked-graph-symmetry.md)
applies since every vertex has degree one or three.

For continuous maps prescribe the vertex images $3,0,3,0$ in that order.
For each parallel edge, go from $3$ to $1$ and back to $0$ along the
other parallel edge. The pendant edges have equal image endpoints.
The [avoiding-walk construction](marked-graph-extensions.md) gives an
ordinarily continuous map with finite fibres and no fixed points.
Since the prescription preserves the chosen pair of marks, the
[map criterion](marked-coarsening-maps.md) gives continuity for this marking.

*Marking $0,1$.* Swap the branch vertices, the leaves, the parallel edges
and the pendant edges. This automorphism moves every edge and every
vertex. Apply the homeomorphism test again.

*Common properties.* The ordinary graph is compact, connected and
metrizable, and each nonempty ordinary open set contains a nondegenerate
arc. The three spaces are continuous images of this graph. The remaining
assertions follow from the [dimension formula](marked-coarsening-dimension.md)
and [compact tests](marked-coarsening-probes.md). $\blacksquare$
