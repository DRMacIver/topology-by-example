---
value: true
status: lean
lean: TopologyByExample.CWSurface.asph
lean_proof: TopologyByExample.CWSurface.asph false
---
Construct a cover using copies of the universal covering tree of $\Theta$.
Above each $C_j$ the components of its inverse image are lines. Indeed,
following its two edges alternately in the tree gives a path which never
backtracks, so it cannot return to a vertex.

Start with a tree above $\Theta_L$. To each line over a $C_j$ attach
a strip $\mathbb R\times I$ covering $C_j\times I$, using the covering
of the circle on the first coordinate. Glue the other boundary of the
strip to a line over $C_j$ in a fresh tree above $\Theta_R$. Repeat
from each new tree with the sides exchanged, using every line to which
no strip has yet been attached. The gluing along a line exists since
both lines are universal covers of the same circle.

Each lifted edge and vertex now has exactly the same incident square
corners as its image. Thus the open stars in the
[subdivision](cw-complex.md) lift to disjoint copies and this is a
covering space. The lifted cell structure is locally finite. Any map
of a sphere of dimension at least two lifts, and the compact lifted
image meets only finitely many cells. It therefore lies in a finite
tree of pieces, enlarging the collection of trees and strips it meets
by the paths between them. Each terminal tree retracts by deformation
onto its attaching line, by moving along the unique arcs to that line.
Collapse the adjacent strip onto its other boundary. Iterating leaves
a single tree, so the lifted map is null-homotopic. Projecting gives
the required null-homotopy. $\blacksquare$
