---
value: false
status: lean
lean: TopologyByExample.DoubledDiscreteReals.not_locallyInjectivelyPathConnectedSpace
---
Let $\gamma : I \to \mathbb{R} \times \{0, 1\}$ be any continuous path. Its composition with the
first projection into the discrete space $\mathbb{R}$ is continuous on the connected interval
$I$, and is therefore constant. Hence $\gamma(I)$ lies inside a single two-point block
$\{x\} \times \{0, 1\}$. Since $I$ is infinite and $\{x\} \times \{0, 1\}$ has only two
points, $\gamma$ cannot be injective.

Thus no two distinct points can be joined by an injective continuous path, so every
[injectively path connected](../../properties/injectively-path-connected.md) subset has at most one point. On the other
hand, every nonempty open set is a union of two-point blocks and therefore contains at least
two points. Consequently no point has an open injectively path connected neighbourhood, and the space is
not locally injectively path connected. $\blacksquare$
