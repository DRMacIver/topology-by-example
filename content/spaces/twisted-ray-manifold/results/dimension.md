---
name: Covering dimension and the optimal number of pieces
status: lean
lean: TopologyByExample.ChartDiagonal.calculation
order: 7
---
## Statement

The twisted ray manifold $X$ has covering dimension three. It is a
union of four zero-dimensional subspaces, and no three suffice.

## Proof

*The dimension bound.* By the [closure calculation](closure.md) and
[transfer through images](../../../theorems/covering-dimension-observations.md)
it suffices to bound the covering dimension of each $P_k(X)$ by three.

The part where the third coordinate is $1$ is a closed subset of
the image and lies on the line of points $(x,1,1,0)$.
The rest is homeomorphic to the chart over $U_k$, since the
[observation recovers chart coordinates](closure.md).
Each part has dimension at most three by the
[Euclidean decomposition](../../../theorems/euclidean-zero-dimensional-pieces.md)
and the [dimension bound from pieces](../../../theorems/dimension-from-zero-dimensional-cover.md).
Apply the [closed $G_\delta$ decomposition](../../../theorems/dimension-closed-gdelta.md)
inside the metrizable image.

*The four pieces.* Fix $k$. The complement of the chart over $U_k$
is the closed $G_\delta$ formed by the [late ray fibres](late-fibres.md).
Project this complement to the first coordinate. Every point lies
in a chart meeting only countably many of these fibres. Each fibre
is contained in some chart, so it can be covered by four
zero-dimensional subspaces. The manifold is regular Hausdorff
and locally second countable by
[perfect normality](../perfectly-normal.md) and the
[Euclidean charts](../locally-n-euclidean.md). Thus
[matching the pieces across fibres](../../../theorems/locally-countable-fibres-pieces.md)
gives four pieces on the closed complement. Match these with the
four pieces in the open chart by
[gluing along the closed $G_\delta$](../../../theorems/zero-dimensional-pieces-closed-gdelta.md).

*Sharpness.* A chart contains a copy of the closed unit three-cube.
It is compact and hence closed in $X$. The Lebesgue covering
theorem gives it dimension at least three, so
[closed subspace inheritance](../../../theorems/closed-subspace-covering-dimension.md)
rules out $\dim X\le 2$. Three zero-dimensional pieces would
restrict to three such pieces on the cube and force its dimension
to be at most two, another contradiction. $\blacksquare$
