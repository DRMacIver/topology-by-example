---
value: true
status: lean
lean: TopologyByExample.RadialMetric.locallyArcConnectedSpace
---
At a nonzero centre $c$, use balls of radius at most $\lVert c\rVert$.
Every point of such a ball is collinear with $c$ and the origin, since the
distance from $c$ to any point $y$ off that line is
$\lVert c\rVert+\lVert y\rVert$. At the origin any radius works.
The segment from the centre to a point of the ball stays in the ball and,
for distinct endpoints, is an arc: the radial metric on a line through
the origin is Euclidean. Two such segments can be
[joined by an arc](../../theorems/joining-arcs-in-hausdorff-spaces.md)
in the ball. $\blacksquare$
