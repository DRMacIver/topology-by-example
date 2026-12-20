---
name: Recognizing a marked multigraph from its topology
kind: general
concerns:
  properties: [gdelta-points, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.MarkedGraph.homeomorphic_iff
---
## Statement

In each of two finite multigraphs with at least one edge, mark some
vertices, including all those of degree zero or two. Count both ends
of a loop. Keep the ordinary open sets missing the marks or having
countable complement.

The spaces are homeomorphic exactly when there are bijections of
vertices and edges preserving incidence and marks in both directions.

## Proof

*Recovering vertices and edges.* The ordinary spaces are uncountable
and metrizable. Each marking is finite, so a homeomorphism
[restores the ordinary topology and the marks](marked-coarsening-recognition.md).
An unmarked vertex is a leaf or a branch point. A leaf has arbitrarily
small ordinary open neighbourhoods that stay connected on puncturing
at the leaf. At a branch point each sufficiently small open neighbourhood
splits on puncturing into at least three nonempty open parts. Neither
test holds at an interior point of an edge. Applying this also to the
inverse, the homeomorphism matches up the vertex sets. The connected
components of their complements are the open edges, and their closures
determine incidence.

*Lifting the bijections.* An edge has its endpoints matched in one
of the two orders, since incidence is preserved in both directions.
Map it linearly to the corresponding edge, reversing the parameter if
necessary. Either orientation works for a loop. These maps agree at
vertices and give an ordinary homeomorphism preserving the marks.
It therefore remains a homeomorphism after coarsening. $\blacksquare$
