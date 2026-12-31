---
name: Covering dimension and zero-dimensional pieces
status: lean
lean: TopologyByExample.ChartDimension.Rudin.Original.calculation
order: 5
---
## Statement

For [Rudin's surface](../index.md), the lower subspace $B$ has
covering dimension one and the whole surface has covering dimension
two. The surface can be covered by three zero-dimensional subspaces,
and no two suffice.

## Proof

*The lower part.* The collapse $p$ is continuous and $B$ is the
zero set of its height coordinate. Thus $B$ is closed and is a
$G_\delta$. It inherits [normality and Hausdorffness](../normal-hausdorff.md).
Horizontal projection $B\to J$ is continuous and onto. Each fibre
is homeomorphic to $J$, as one sees in the chart centred at its
abscissa. Every lower point has a neighbourhood in $B$ meeting
only countably many fibres since each chart has countable lower
support.

The [normality argument](../normal-hausdorff.md) shows that disjoint
closed subsets of $B$ have projected closures meeting in at most
countably many points. Apply the [dimension bound for locally
countable families of fibres](../../../theorems/countable-traces-dimension-one.md).
It gives $\dim B\le 1$. A fibre is connected and contains two
distinct points, so they cannot be separated by a clopen set in
$B$. Hence $B$ cannot have
[covering dimension zero](../../../theorems/ultranormal-iff-covering-dimension-zero.md).

*The full surface.* The upper part $A$ is an ordinary open square.
It has a [cover by three zero-dimensional subspaces](../../../theorems/euclidean-zero-dimensional-pieces.md),
so [its dimension is at most two](../../../theorems/dimension-from-zero-dimensional-cover.md).
The [closed $G_\delta$ decomposition](../../../theorems/dimension-closed-gdelta.md)
gives $\dim M\le 2$.

The upper square contains a copy of the
[closed square](../../closed-square/dim-at-most-one.md), which
has dimension greater than one. This copy is compact and hence
closed in $M$, so [closed subspace inheritance](../../../theorems/closed-subspace-covering-dimension.md)
rules out $\dim M\le 1$.

*The number of pieces.* The lower part has a
[cover by two zero-dimensional subspaces](../../../theorems/line-fibre-pieces.md).
Repeat one of them to obtain three pieces. The surface is regular and
locally second countable by its charts. Thus the three pieces on each
side of $B$ [can be matched](../../../theorems/zero-dimensional-pieces-closed-gdelta.md)
to give three zero-dimensional pieces covering $M$. Any cover by
two would restrict to a cover of the closed square by two
zero-dimensional sets, [forcing its dimension to be at most one](../../../theorems/dimension-from-zero-dimensional-cover.md). $\blacksquare$
