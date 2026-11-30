---
value: true
status: lean
lean: TopologyByExample.HalfDisc.locallyPathConnectedSpace
---
We give each point a neighbourhood base of path connected sets.

*At a point $p \in H$.* The Euclidean open discs centred at $p$ and contained in $H$ form a
neighbourhood base at $p$, since $H$
[is an open subspace carrying its Euclidean topology](results/open-half-plane-euclidean.md). Each
is convex, so any two of its points are joined by a path inside it in the Euclidean topology, by
the theorem that
[two points of a convex set are joined by a path inside it](../../theorems/convex-set-path-connected.md),
and this is a path in the half-disc topology too, since $H$ carries its Euclidean topology.

*At a point $(x, 0)$.* The basic neighbourhoods $B = \{(x, 0)\} \cup H_r(x)$, $r > 0$, form a
neighbourhood base; we show that each is path connected. The half-disc $H_r(x)$ is convex, being the
intersection of a Euclidean disc and the half-plane $H$, and it lies in $H$, so, as at a point of
$H$, any two of its points are joined by a path inside it. The vertical segment
$\gamma(t) = (x, tr/2)$, $t \in [0, 1]$, joins $(x, 0)$ to $(x, r/2) \in H_r(x)$ inside $B$. It is
continuous at each $t > 0$, as a path in $H$, and at $0$: given $s > 0$, it maps the points
$t < \min(1, 2s/r)$ into $\{(x, 0)\} \cup H_s(x)$, since $(x, b) \in H_s(x)$ for $0 < b < s$. So
every point of $B$ is joined inside $B$ to $(x, r/2)$. $\blacksquare$
