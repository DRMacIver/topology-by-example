---
value: false
status: lean
lean: TopologyByExample.DeletedDiameter.not_semiregularSpace
---
Let $V$ be a regular open set containing the origin $o$; we show that $V \not\subseteq B_1(o)$. The
set $V$ contains some $B_r(o)$. The closure of $B_r(o)$ contains $D_r(o)$: a point $z$ of $D_r(o)$
is the limit of the points of $D_r(o)$ on the vertical line through $z$ just above or just below it,
which lie off the $x$-axis and so in $B_r(o)$, and the vertical line is continuous
([lines that are not horizontal are](results/non-horizontal-lines.md)). Since $D_r(o)$ is
[open](results/finer-than-euclidean.md), $D_r(o) \subseteq \operatorname{int} \overline{V} = V$.
The point $(\min(r, 1)/2, 0)$ lies in $D_r(o)$ but not in $B_1(o)$. So the regular open sets do not
form a base. $\blacksquare$
