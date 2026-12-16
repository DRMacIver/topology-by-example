---
value: true
status: lean
lean: TopologyByExample.RadialMetric.locallyInjectivelyPathConnectedSpace
---
We show that every point $c \in X$ has a neighbourhood base of injectively path connected
open balls. For $c \ne 0$, consider the open ball $B(c, r)$ with
$0 < r \le \|c\|$. Every point $y \in B(c, r)$ is radially aligned with $c$:
otherwise $d(c, y) = \|c\| + \|y\| \ge \|c\| \ge r$, a contradiction. For
$c = 0$, every open ball $B(0, r)$ ($r > 0$) consists of points radially
aligned with $0$.

In either case, every point $y$ in the ball lies on a line through the origin
together with $c$, and
[the radial metric restricts to the Euclidean metric on each such line](results/lines-euclidean.md).
The straight segment joining $c$ to $y$ therefore stays inside the ball and,
for $y \ne c$, is an arc from $c$ to $y$. Given any two distinct points $x, y$
in the ball, their arcs to $c$ can be
[joined to form an arc from $x$ to $y$ inside the ball](../../theorems/joining-arcs-in-hausdorff-spaces.md),
since the metric space $X$ is Hausdorff. Hence these open balls are injectively path
connected and form a neighbourhood base at every point. $\blacksquare$
