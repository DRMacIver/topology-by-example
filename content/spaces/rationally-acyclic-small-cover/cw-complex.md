---
value: true
status: lean
lean: TopologyByExample.CubeManifold.small_cw
---
The vertex labels on each clique are linearly independent over
$\mathbb F_2$. To check this, take an edge of each pentagon.
If the four endpoints include both $0$ and $5$, replace one of
these two vertices by $10$, taking both choices. This lists the
maximal cliques. In each case the four labels have determinant
one modulo two.

A sign change in $G$ supported on a clique must therefore be
the identity. The [cubical cell construction](../../theorems/cubical-graph-cw.md)
gives one cell for each orbit of open cubes. $\blacksquare$
