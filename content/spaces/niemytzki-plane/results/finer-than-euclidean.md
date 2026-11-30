---
name: The topology is finer than the Euclidean topology
status: lean
lean: TopologyByExample.Niemytzki.continuous_toPlane
order: 1
---
## Statement

The inclusion of $N$ into the plane $\mathbb{R}^2$ with its Euclidean topology is continuous.

## Proof

Let $V \subseteq \mathbb{R}^2$ be open in the Euclidean topology; we show that $V \cap N$ is open in
$N$. A point $p \in V \cap H$ is the centre of a Euclidean open disc contained in $V$, and of a
smaller one contained in $V \cap H$. A point $(x, 0) \in V$ is the centre of a Euclidean open disc
of some radius $2r > 0$ contained in $V$, and $D_r(x)$ lies in it: if $(a, b) \in D_r(x)$, then
$b^2 \le (a - x)^2 + b^2 < 2rb$ gives $b < 2r$, so $(a - x)^2 + b^2 < 2rb < 4r^2$. $\blacksquare$
