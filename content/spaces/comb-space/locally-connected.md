---
value: false
status: lean
lean: TopologyByExample.CombSpace.not_locallyConnectedSpace
---
We show that the point $p = (0, 1)$ has no connected neighbourhood contained in
the neighbourhood $U = \{(x, y) \in C : y > 1/2\}$ of $p$. Then $p$ has no
neighbourhood base of connected sets, so the space is not
[locally connected](../../properties/locally-connected.md).

Suppose that $V \subseteq U$ is a connected neighbourhood of $p$. The tips
$(1/n, 1)$ of the teeth converge to $p$, so $V$ contains some $(1/n, 1)$. Every
point of $V$ lies above the base, so
[$V$ lies in a single tooth](results/connected-sets-in-one-tooth.md), and $p$ and
$(1/n, 1)$ have the same first coordinate. But $0 \ne 1/n$. $\blacksquare$
