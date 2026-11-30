---
name: Homeomorphic to a closed half-plane
status: lean
lean: TopologyByExample.ClosedHalfPlane.isClosed_and_nonempty_homeomorph
order: 1
---
## Statement

The set $H = \{(x, y) \in \mathbb{R}^2 : y \ge 0\}$ is closed in the
[Euclidean plane](../../plane/index.md), and $\mathbb{R} \times [0, 1)$ is
homeomorphic to $H$ with the topology it inherits from the plane.

## Proof

*$H$ is closed.* Its complement $\{(x, y) : y < 0\}$ is the preimage of the open
ray $\{y : y < 0\}$ under the continuous projection $(x, y) \mapsto y$, so it is
open.

*The homeomorphism.* The map $\varphi(t) = t / (1 - t)$ is a homeomorphism of
$[0, 1)$ onto $[0, \infty)$, by the theorem that
[the interval $[0, 1)$ is homeomorphic to the half-line $[0, \infty)$](../../half-open-interval/results/homeomorphic-to-half-line.md).
So $(x, t) \mapsto (x, \varphi(t))$ is a homeomorphism of $\mathbb{R} \times [0, 1)$
onto $\mathbb{R} \times [0, \infty)$, with inverse $(x, s) \mapsto (x, \varphi^{-1}(s))$,
both continuous since their coordinates are. The product topology on
$\mathbb{R} \times [0, \infty)$ is the topology it inherits from the plane, since
the product of subspaces carries the subspace topology of the product, and as a
set $\mathbb{R} \times [0, \infty) = H$. $\blacksquare$
