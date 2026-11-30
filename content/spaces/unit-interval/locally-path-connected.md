---
value: true
status: lean
lean: TopologyByExample.UnitInterval.locallyPathConnectedSpace
---
Let $x \in I$ and let $N$ be a neighbourhood of $x$. There is $\varepsilon > 0$ with
$J = \{t \in I : |t - x| < \varepsilon\} \subseteq N$. The set $J$ is an interval,
so it is convex, and any two of its points are joined by a path in $J$, by the
theorem that
[two points of a convex set are joined by a path inside it](../../theorems/convex-set-path-connected.md).
So $J$ is a path connected neighbourhood of $x$ inside $N$. $\blacksquare$
