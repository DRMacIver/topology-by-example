---
name: Sphere
aliases: ['$S^2$', two-sphere, 'unit sphere in $\mathbb{R}^3$']
cross_ids:
  pi-base: S000169
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.Sphere.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.Sphere.nontrivial}
lean:
  type: "Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1"
  module: TopologyByExample.Spaces.Sphere
forms:
  subject: the sphere
---
## Definition

The **sphere** is the set
$$S^2 = \{x \in \mathbb{R}^3 : |x| = 1\}$$
of unit vectors of Euclidean space, with the topology of the Euclidean metric
$d(x, y) = |x - y|$.

*Stereographic projection* from a point $p \in S^2$ identifies $S^2 \setminus \{p\}$
with a plane. For the north pole $N = (0, 0, 1)$ it is the map
$$\sigma(x_1, x_2, x_3) = \frac{(x_1, x_2)}{1 - x_3}$$
from $S^2 \setminus \{N\}$ to $\mathbb{R}^2$, sending $x$ to the point where the line
through $N$ and $x$ meets the plane $x_3 = 0$. Its inverse is
$$\sigma^{-1}(u) = \frac{(2u, |u|^2 - 1)}{|u|^2 + 1}, \qquad u \in \mathbb{R}^2 .$$
Both maps are continuous, and a direct computation (using
$x_1^2 + x_2^2 = (1 - x_3)(1 + x_3)$) shows that they are mutually inverse, so
$\sigma$ is a homeomorphism of $S^2 \setminus \{N\}$ onto $\mathbb{R}^2$. For any
other $p \in S^2$, a rotation of $\mathbb{R}^3$ taking $p$ to $N$ restricts to a
homeomorphism of $S^2$, so $S^2 \setminus \{p\}$ is homeomorphic to $\mathbb{R}^2$
as well.

## Description

The sphere is [compact](compact.md) and [metrizable](metrizable.md),
[path connected](path-connected.md) and
[locally injectively path connected](locally-injectively-path-connected.md), and
[infinite](finite.md): the same properties as the
[circle](../circle/index.md). It is the
[one-point compactification of the plane](results/one-point-compactification.md).
Cutting out two points tells the sphere and the circle apart: removing any two
points [leaves the sphere connected](results/two-points-connected.md), while
[removing two points disconnects the circle](../circle/results/two-points-disconnect.md),
so [the sphere is not homeomorphic to the circle](results/not-homeomorphic-to-circle.md).
