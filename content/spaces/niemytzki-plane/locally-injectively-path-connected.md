---
value: true
status: lean
lean: TopologyByExample.Niemytzki.locallyInjectivelyPathConnectedSpace
---
We show that every point of $N$ has a neighbourhood base of injectively path connected open sets.

For a point of $H$, Euclidean open discs contained in $H$ form an open neighbourhood base because $H$ is an [open subspace carrying its Euclidean topology](results/open-half-plane-euclidean.md), and every Euclidean open disc is convex and hence injectively path connected (by straight-line segments).

For a point $(x, 0) \in L$, consider a basic open neighbourhood $U = \{(x, 0)\} \cup D_r(x)$ with $r > 0$. Any two distinct points of $D_r(x)$ are joined by a straight-line segment in $D_r(x)$, which is an arc in $U$. The vertical segment $\gamma(t) = (x, tr)$ ($t \in I$) from $(x, 0)$ to the centre $(x, r)$ of $D_r(x)$ is injective and lies in $U$; it is continuous on $(0, 1]$ because $H$ has its Euclidean topology, and continuous at $t = 0$ because for every $s > 0$ the tangent disc $D_s(x)$ contains $(x, y)$ whenever $0 < y < 2s$. Thus $\gamma$ is an arc in $U$ from $(x, 0)$ to $(x, r)$. Since $N$ is [Hausdorff](t2.md), [joining arcs in a Hausdorff space](../../theorems/joining-arcs-in-hausdorff-spaces.md) combines $\gamma$ with the straight-line segment from $(x, r)$ to any other point $q \in D_r(x)$ to give an arc in $U$ from $(x, 0)$ to $q$. Hence $U$ is injectively path connected. $\blacksquare$
