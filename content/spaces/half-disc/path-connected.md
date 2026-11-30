---
value: true
status: lean
lean: TopologyByExample.HalfDisc.pathPreconnectedSpace
---
We join every point to $c = (0, 1/2)$; then any two points are joined through $c$. The half-plane
$H$ is convex, so any two of its points are joined by a path in $H$ with its Euclidean topology, by
the theorem that
[two points of a convex set are joined by a path inside it](../../theorems/convex-set-path-connected.md),
and this is a path in the half-disc topology, since
[$H$ carries its Euclidean topology](results/open-half-plane-euclidean.md). A point $(x, 0)$ is
joined to $(x, 1/2) \in H$ by the vertical segment $\gamma(t) = (x, t/2)$, $t \in [0, 1]$. It is
continuous at each $t > 0$, as a path in $H$, and at $0$: given $r > 0$, it maps the points
$t < \min(1, 2r)$ into $\{(x, 0)\} \cup H_r(x)$, since $(x, s) \in H_r(x)$ for $0 < s < r$.
$\blacksquare$
