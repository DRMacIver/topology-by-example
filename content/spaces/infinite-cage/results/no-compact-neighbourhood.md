---
name: The end $(0, 5/2, 0)$ of $B_1$ has no compact neighbourhood
status: lean
lean: TopologyByExample.InfiniteCage.not_isCompact_of_mem_nhds_corner
order: 3
---
## Statement

No neighbourhood of the point $e = (0, 5/2, 0)$ in $X$ is compact.

## Proof

Suppose that $K$ is a compact neighbourhood of $e$ in $X$. It contains the points of $X$ within some
distance $\varepsilon > 0$ of $e$ (in the maximum of the coordinate distances). Let
$\delta = \min(\varepsilon/2, 1/4)$ and $y = 5/2 + \delta$. For every $k \ge 1$ the point
$(1/k, y, 0)$ lies on $A_k$, since $0 \le y \le 3 \le 3k$, and these points converge to
$(0, y, 0)$, which is at distance $\delta < \varepsilon$ from $e$. So $(1/k, y, 0) \in K$ for all
large $k$, and since $K$ is compact, hence closed in $\mathbb{R}^3$, also $(0, y, 0) \in K \subseteq X$.

But $(0, y, 0) \notin X$. Its first coordinate is $0$, so it is not on any $A_n$. It is not on
$B_1$, since $y > 5/2$, nor on any $B_n$ with $n \ge 2$, since $y < 3 < 2n - \frac12$. A point of
$C_n$ has second coordinate $2n$, and $2 < y < 4$. This is a contradiction. $\blacksquare$
