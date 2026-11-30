---
value: true
status: lean
lean: TopologyByExample.Sphere.locallyPathConnectedSpace
---
Let $x \in S^2$, let $N$ be a neighbourhood of $x$, and let $p = -x$. The set
$W = S^2 \setminus \{p\}$ is open in $S^2$ and contains $x$, and there is a
homeomorphism $h$ of $W$ onto $\mathbb{R}^2$ (stereographic projection from $p$).
The set $h(N \cap W)$ is a neighbourhood of $h(x)$ in $\mathbb{R}^2$, so it contains
an open ball $B$ about $h(x)$. The ball is convex, so any two of its points are
joined by a path in it, by the theorem that
[two points of a convex set are joined by a path inside it](../../theorems/convex-set-path-connected.md).
Then $h^{-1}(B)$ is open in $W$, hence in $S^2$, it contains $x$, it lies in $N$, and
any two of its points are joined by a path in it. $\blacksquare$
