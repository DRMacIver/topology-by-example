---
value: true
status: lean
lean: TopologyByExample.Niemytzki.locallyPathConnectedSpace
---
We give each point a neighbourhood base of path connected sets.

*At a point $p \in H$.* The Euclidean open discs centred at $p$ and contained in $H$ form a
neighbourhood base at $p$. Each is convex, so it is path connected in the Euclidean topology, by the
theorem that [two points of a convex set are joined by a path inside it](../../theorems/convex-set-path-connected.md),
and so in $N$, since $H$
[is an open subspace of $N$ carrying its Euclidean topology](results/open-half-plane-euclidean.md).

*At a point $(x, 0)$.* We show that each basic neighbourhood $B = \{(x, 0)\} \cup D_r(x)$, $r > 0$,
is path connected. The disc $D_r(x)$ is convex, so, as above, any two of its points are joined by a
path inside it. The path $\gamma(t) = (x, rt)$, $t \in [0, 1]$, joins $(x, 0)$ to the centre
$(x, r)$ of the disc inside $B$, since $(x, rt) \in D_r(x)$ for $0 < t \le 1$ (as $(rt)^2 < 2r \cdot rt$).
It is continuous at $t > 0$ as a path in $H$, and at $0$ because, given $s > 0$, it maps the
points $t < 2s/r$ into $\{(x, 0)\} \cup D_s(x)$. So every point of $B$ is joined inside $B$ to
$(x, r)$. $\blacksquare$
