---
value: true
status: lean
lean: TopologyByExample.Niemytzki.pathPreconnectedSpace
---
We show that every point of $N$ is joined by a path to $(0, 1)$.

*Points of $H$.* The half-plane $H$ is convex, so any two of its points are joined by a path in $H$
for the Euclidean topology, by the theorem that
[two points of a convex set are joined by a path inside it](../../theorems/convex-set-path-connected.md).
Since $H$ [is an open subspace of $N$ carrying its Euclidean topology](results/open-half-plane-euclidean.md),
it is a path in $N$.

*Points of the axis.* Let $x \in \mathbb{R}$ and $\gamma(t) = (x, t)$ for $t \in [0, 1]$. It is
continuous at every $t > 0$, as a path in $H$ for the Euclidean topology. It is continuous at $0$:
given $r > 0$, for $0 < t < 2r$ the point $(x, t)$ lies in $D_r(x)$, since $t^2 < 2rt$; so $\gamma$
maps $[0, 2r)$ into the basic neighbourhood $\{(x, 0)\} \cup D_r(x)$. Hence $\gamma$ joins
$(x, 0)$ to $(x, 1) \in H$, which is joined to $(0, 1)$. $\blacksquare$
