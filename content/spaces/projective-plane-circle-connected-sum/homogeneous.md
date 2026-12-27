---
value: true
status: lean
lean: TopologyByExample.CWConnectedSum.Projective.homogeneous
---
By [compactness](compact.md) a finite family of
[four-dimensional charts](results/charts.md) covers $M$.
Their countable bases together form a countable base for $M$.
Being Hausdorff as a subspace of $P\times Q$, it is a four-manifold.

Fix a point in one chart and a closed
ball in the chart image with the point in its interior. Within the ball,
a homeomorphism fixing the boundary moves that point to any other
interior point. Map each ray segment from the first point to the boundary
linearly onto the segment from the second point to the same boundary
point. Interchanging the points supplies the inverse.
Extend by the identity off the ball. This is continuous by pasting,
since the closed ball is compact and $M$ is Hausdorff.
Every homeomorphism orbit is therefore open.
By [connectedness](connected.md) there is only one orbit. $\blacksquare$
