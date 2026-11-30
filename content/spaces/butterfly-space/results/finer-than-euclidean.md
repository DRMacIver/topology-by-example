---
name: The topology is finer than the Euclidean topology
status: lean
lean: TopologyByExample.Butterfly.continuous_toPlane
order: 1
---
## Statement

The inclusion of $X$ into the plane $\mathbb{R}^2$ with its Euclidean topology is continuous.

## Proof

Let $V \subseteq \mathbb{R}^2$ be open in the Euclidean topology; we show that $V \cap X$ is open in
$X$. A point $p \in V \cap H$ is the centre of a Euclidean open disc contained in $V$, and of a
smaller one contained in $V \cap H$. A point $(x, 0) \in V$ is the centre of a Euclidean open square
$(x - r, x + r) \times (-r, r)$ contained in $V$, for some $r > 0$. Let $\varepsilon = \min(r, 1)$.
A point $(a, b)$ of $W_\varepsilon(x)$ has $|a - x| < \varepsilon \le r$ and
$0 \le b < \varepsilon |a - x| < \varepsilon \le r$, so $B_\varepsilon(x)$ lies in the square, and
hence in $V$. $\blacksquare$
