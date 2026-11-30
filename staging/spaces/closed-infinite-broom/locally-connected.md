---
value: false
status: lean
lean: TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace
---
We show that the point $e = (1, 0)$ has no connected neighbourhood contained in the neighbourhood
$U = \{(x, y) \in C : x > 1/2\}$ of $e$. Then $e$ has no neighbourhood base of connected sets, so
$C$ is not [locally connected](../../properties/locally-connected.md).

Suppose that $V \subseteq U$ is a connected neighbourhood of $e$. The ends $(1, 1/(n + 1))$ of the
bristles converge to $e$, so $V$ contains one of them. All points of $V$ lie to the right of the
vertical axis, so [$V$ lies on a single segment through the origin](results/one-segment.md): its
points $e$ and $(1, 1/(n + 1))$ have the same slope. But the slope of $e$ is $0$ and that of
$(1, 1/(n + 1))$ is $1/(n + 1) \ne 0$. $\blacksquare$
