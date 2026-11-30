---
value: true
status: lean
lean: TopologyByExample.HalfOpenInterval.locallyPathConnectedSpace
---
Let $x \in J$ and let $N$ be a neighbourhood of $x$ in $J$. There is
$\varepsilon > 0$ with $W = \{t \in J : |t - x| < \varepsilon\} \subseteq N$. The
set $W$ is the intersection of the convex sets $J$ and
$(x - \varepsilon, x + \varepsilon)$, so it is convex, and any two of its points
are joined by a path in $W$, by the theorem that
[two points of a convex set are joined by a path inside it](../../theorems/convex-set-path-connected.md).
So $W$ is a path connected neighbourhood of $x$ inside $N$. $\blacksquare$
