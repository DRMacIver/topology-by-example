---
name: Marking a top cell in a cubical quotient
kind: general
concerns: {properties: [cw-complex, compact]}
status: lean
lean: TopologyByExample.CubeManifold.marked
---
## Statement

Use the [cubical quotient](cubical-graph-cw.md) of a finite graph
by a group of sign changes in which every nonidentity element
reverses a set of coordinates that is not a clique. A largest
clique $T$ of positive size $d$ gives a finite cell decomposition
of the quotient with a distinguished $d$-cell. Every cell has
dimension at most $d$, and a point on the boundary of the
distinguished characteristic disk maps to a vertex.

## Proof

Use the [cells indexed by cube orbits](cubical-graph-cw.md).
Each dimension is the size of a clique. Mark the orbit of the
cube with free coordinates in $T$ and all other coordinates
equal to one. Every representative still has $d$ free coordinates.

Take the corner with all free coordinates equal to one. This is
a boundary point since $d>0$. Every coordinate of its image has
absolute value one in every representative, so the open cube
containing that image has no free coordinates. $\blacksquare$
