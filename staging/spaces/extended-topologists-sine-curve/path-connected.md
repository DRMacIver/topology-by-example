---
value: true
status: lean
lean: TopologyByExample.ExtendedTopologistsSineCurve.pathPreconnectedSpace
---
We show that every point of $T$ is joined by a path in $T$ to the point $q = (2/\pi, 1)$; then
any two points are joined through $q$. The point $q$ lies in $G$, since $0 < 2/\pi \le 1$ and
$\sin(\pi/2) = 1$, and in $H$.

*Points of $G$.* Two points $(a, \sin(1/a))$ and $(b, \sin(1/b))$ of $G$ are joined by the
path $t \mapsto (x_t, \sin(1/x_t))$ with $x_t = (1 - t)a + tb$, $t \in [0, 1]$, which is
continuous since $x_t$ stays in $(0, 1]$, where $x \mapsto \sin(1/x)$ is continuous. So every
point of $G$ is joined to $q$.

*Points of $H$ and $L$.* The segments $H$ and $L$ are convex, so
[two points of either are joined by a path inside it](../../theorems/convex-set-path-connected.md).
A point of $H$ is joined to $q$ inside $H$. A point of $L$ is joined inside $L$ to $(0, 1)$,
which lies in $H$ and is joined to $q$ inside $H$; following the first path by the second joins
the point to $q$. $\blacksquare$
