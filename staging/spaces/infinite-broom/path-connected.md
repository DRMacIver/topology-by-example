---
value: false
status: lean
lean: TopologyByExample.InfiniteBroom.not_pathPreconnectedSpace
---
We show that no path in $B$ joins the point $(1, 0)$ to $o$. Suppose that
$\gamma : [0, 1] \to B$ is a path with $\gamma(0) = (1, 0)$ and $\gamma(1) = o$, and write
$\gamma(t) = (x(t), y(t))$. Let
$$A = \{t \in [0, 1] : y(t) = 0 \text{ and } x(t) \ge 1/2\}.$$
It contains $0$ but not $1$, and it is closed, since $x$ and $y$ are continuous. We show that it is
open in $[0, 1]$; this contradicts the connectedness of $[0, 1]$.

Let $t \in A$. The only points of $B$ on the horizontal axis are $o$ and the points of
$(1/2, 1] \times \{0\}$, so $x(t) > 1/2$. By continuity there is an interval $J$, open in
$[0, 1]$ and containing $t$, with $x(s) > 1/2$ for $s \in J$. The set $\gamma(J)$ is connected, it
lies in the closed infinite broom, and all its points lie to the right of the vertical axis; so
[it lies on a single segment through the origin](../closed-infinite-broom/results/one-segment.md):
all its points have the same slope $y/x$ as $\gamma(t)$, which is $0$. So $y(s) = 0$ and
$x(s) > 1/2$ for every $s \in J$, that is, $J \subseteq A$. $\blacksquare$
