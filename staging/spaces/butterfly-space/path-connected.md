---
value: true
status: lean
lean: TopologyByExample.Butterfly.pathPreconnectedSpace
---
We join every point of $X$ to $c = (0, 1)$ by a path; then any two points are joined through $c$.
The open half-plane $H$ is convex, so any two of its points are joined by a path in $H$ with its
Euclidean topology, by the theorem that
[two points of a convex set are joined by a path inside it](../../theorems/convex-set-path-connected.md),
and this is a path in $X$, since
[$H$ is a subspace of $X$ with its Euclidean topology](results/open-half-plane-euclidean.md). A
point $(x, 0)$ is joined to the point $(x + 1, 1)$ of $H$ inside the bow-tie $B_2(x)$, which
contains $(x + 1, 1)$, since $|1| < 2$ and $1 < 2 \cdot 1$, and
[is path connected](results/bow-ties-path-connected.md). $\blacksquare$
