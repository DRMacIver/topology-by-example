---
value: false
status: lean
lean: TopologyByExample.IntegerBroom.not_locallyConnectedSpace
---
We show that the point $(1, 0)$ has no connected neighbourhood contained in its neighbourhood $Y$.
Suppose that $N \subseteq Y$ is one. The projection $(n, \theta) \mapsto \theta$ from $Y$ to $T$ is
continuous, so it maps $N$ onto a connected subset of $T \subseteq \mathbb{R}$, an interval; since $T$
is countable, this interval is a single point, $0$. But $N$ is a neighbourhood of $(1, 0)$ in $Y$, so
it contains a basic set $\{n : n \ge m\} \times V$ containing $(1, 0)$, with $m \le 1$ and $V$ open in
$T$; since $0 \in V$, it contains a point $(1, 1/k)$. This is a
contradiction, so $B$ is not [locally connected](../../properties/locally-connected.md).
$\blacksquare$
