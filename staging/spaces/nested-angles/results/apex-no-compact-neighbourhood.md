---
name: The vertex of the angles has no compact neighbourhood
status: lean
lean: TopologyByExample.NestedAngles.not_isCompact_of_mem_nhds_apex
order: 1
---
## Statement

No neighbourhood of the point $a = (0, 1)$ in $X$ is compact.

## Proof

Suppose that $K$ is a compact neighbourhood of $a$ in $X$. It contains the points of $X$ in some
square $\{(x, y) : |x| < \varepsilon,\ |y - 1| < \varepsilon\}$ with $\varepsilon > 0$. Let
$x = \min(\varepsilon/2, 1)$. For every $n \ge 1$ the point $p_n = (x, 1 - x/(n + 1))$ lies on
$S_n$, since $0 < x \le 1 \le n$, and it lies in the square, since $0 < x/(n + 1) < \varepsilon$.
So $p_n \in K$ for all $n$. The set $K$ is compact, hence closed in the plane, and the points $p_n$
converge to $(x, 1)$, so $(x, 1) \in K \subseteq X$. But no point of $X$ other than $a$ lies on
the line $y = 1$ (the half-lines and the axis lie below $y = 1/2$, and a point of $S_n$ with
$y = 1$ has $x = 0$), and $x > 0$. This is a contradiction. $\blacksquare$
