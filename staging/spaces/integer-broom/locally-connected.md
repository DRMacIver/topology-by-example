---
value: false
status: lean
lean: TopologyByExample.IntegerBroom.not_locallyConnectedSpace
---
We show that the point $(1, 0)$ has no connected neighbourhood contained in its neighbourhood $Y$.
Suppose that $N \subseteq Y$ is one. The projection $(n, \theta) \mapsto \theta$ from $Y$ to $T$ is
continuous, so it maps $N$ onto a connected subset of $T \subseteq \mathbb{R}$, an interval; since $T$
is countable, this interval is a single point, $0$. But $N$ is open in $Y$, so it contains a basic set
$\{n : n \ge 1\} \times V$ with $0 \in V$ open in $T$, hence a point $(1, 1/k)$. This is a
contradiction, so $B$ is not [locally connected](../../properties/locally-connected.md).
$\blacksquare$
