---
value: false
status: lean
lean: TopologyByExample.NestedRectangles.not_locallyConnectedSpace
---
We show that the point $e = (1, 0)$ has no connected neighbourhood contained in the neighbourhood
$$U = \{(x, y) \in N : x > 3/4,\ |y| < 1/2\}$$
of $e$, so $N$ is not [locally connected](../../properties/locally-connected.md).

A point of $U$ lies on no horizontal side, since those have $|y| \ge 1$, and not on $L_2$; so it
lies on $L_1$ or on the right side of some $R_k$, and its abscissa is $1$ or $k/(k + 1)$. Suppose
that $V \subseteq U$ is a connected neighbourhood of $e$. The abscissa is a continuous function on
$V$, so its image is a connected subset of $\mathbb{R}$, that is, an interval; it lies in the
countable set $\{1\} \cup \{k/(k + 1) : k \ge 1\}$ and contains $1$, so it is $\{1\}$. But the points
$(k/(k + 1), 0)$ of $N$ converge to $e$, so $V$ contains one of them, whose abscissa is not $1$. This
is a contradiction. $\blacksquare$
