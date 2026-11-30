---
value: false
status: lean
lean: TopologyByExample.InfiniteCage.not_locallyConnectedSpace
---
Let $b = (0, 15/8, 0)$, a point of $B_1$, and let $U$ be its neighbourhood
$\{(x, y, z) \in X : 7/4 < y < 2\}$. A point of $U$ does not lie on any arc $C_n$, whose points have
second coordinate $2n \ge 2$; so it lies on some $A_k$ or $B_n$, and its first coordinate lies in the
countable set $T = \{0\} \cup \{1/k : k \ge 1\}$.

Suppose that $V \subseteq U$ is a connected neighbourhood of $b$. The first coordinate is continuous,
so it maps $V$ onto a connected subset of $\mathbb{R}$, an interval, contained in $T$ and containing
$0$; so it is $\{0\}$. But the points $(1/k, 15/8, 0)$ of the segments $A_k$ converge to $b$, so $V$
contains one of them, whose first coordinate is not $0$. So $b$ has no neighbourhood base of
connected sets, and $X$ is not [locally connected](../../properties/locally-connected.md).
$\blacksquare$
