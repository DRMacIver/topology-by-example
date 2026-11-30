---
name: The sets $H$ and $K$ are closed
status: lean
lean: TopologyByExample.VaughanSpace.isClosed_setOf_isExtra
order: 5
---
## Statement

The sets $H$ and $K$ are closed in $V$.

## Proof

We show that $H$ is closed; exchanging the roles of $H$ and $K$ gives the same for $K$. Let
$y \notin H$. If $y = (\delta, j)$, its basic neighbourhoods consist of points of the
columns, none of which is in $H$. If $y = t_\alpha \in K$, its basic neighbourhood
$\{t_\alpha\} \cup \{(\alpha, j) : j \ge 0\}$ misses $H$. If $y = k_\mu$, every point of its
basic neighbourhood $W(0, 0)$ has colour $K$ at $\mu$, while every point of $H$ has colour
$H$ at every ordinal. $\blacksquare$

The sets $H$ and $K$ are disjoint, by their definition.
