---
value: true
status: lean
lean: instance
---
We give each point of $X$ a neighbourhood base of path connected sets.

*At a point $p \in H$.* The Euclidean open discs centred at $p$ and contained in $H$ form a
neighbourhood base at $p$ in $X$, since $H$
[is an open subspace of the Niemytzki plane with its Euclidean topology](../niemytzki-plane/results/open-half-plane-euclidean.md).
Each is convex, hence path connected, by the theorem that
[two points of a convex set are joined by a path inside it](../../theorems/convex-set-path-connected.md).

*At a point $(q, 0)$, $q \in \mathbb{Q}$.* The sets $B = \{(q, 0)\} \cup D_r(q)$, $r > 0$, form a
neighbourhood base at $(q, 0)$ in $X$, and they lie in $X$. We show that each is path connected. The
disc $D_r(q)$ is convex and lies in $H$, so any two of its points are joined by a path inside it,
as above. The path $\gamma(t) = (q, rt)$, $t \in [0, 1]$, joins $(q, 0)$ to the centre $(q, r)$
inside $B$, since $(q, rt) \in D_r(q)$ for $0 < t \le 1$ (as $(rt)^2 < 2r \cdot rt$). It is
continuous at $t > 0$ as a path in $H$, and at $0$ because, given $s > 0$, it maps the points
$t < 2s/r$ into $\{(q, 0)\} \cup D_s(q)$. So every point of $B$ is joined inside $B$ to $(q, r)$.
$\blacksquare$
