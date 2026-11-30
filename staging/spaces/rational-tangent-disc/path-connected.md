---
value: true
status: lean
lean: instance
---
We join every point of $X$ to $c = (0, 1)$ by a path in $X$; then any two points are joined through
$c$. The open half-plane $H$ is convex, so any two of its points are joined by a path in $H$ with
its Euclidean topology, by the theorem that
[two points of a convex set are joined by a path inside it](../../theorems/convex-set-path-connected.md),
and this is a path in $X$, since $H$
[is a subspace of the Niemytzki plane with its Euclidean topology](../niemytzki-plane/results/open-half-plane-euclidean.md).
A point $(q, 0)$, $q \in \mathbb{Q}$, is joined to $(q, 1) \in H$ by the path
$\gamma(t) = (q, t)$, $t \in [0, 1]$, in $X$. It is continuous at each $t > 0$, as a path in $H$, and
at $0$: given $s > 0$, the points $(q, t)$ with $0 < t < 2s$ lie in $D_s(q)$, since $t^2 < 2st$, so
$\gamma$ maps $[0, 2s)$ into the basic neighbourhood $\{(q, 0)\} \cup D_s(q)$. $\blacksquare$
