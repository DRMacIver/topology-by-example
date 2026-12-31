---
value: true
status: lean
lean: TopologyByExample.NiemytzkiFanCantor.separableSpace
---
Let $F_+$ be the part of the fan at positive height. The Niemytzki plane
has the [Euclidean topology above the axis](../niemytzki-plane/results/open-half-plane-euclidean.md),
so $F_+$ is second countable and hence separable.

Fix $c\in C$ and $r>0$. Choose a point of $F_+$ on the ray towards
$(c,0)$ at height $0<y<\min(1/2,r)$. Such a height exists since both the
rationals and the irrationals are dense. The point has first coordinate
$a=(1-2y)c+y$. Its squared distance to the centre $(c,r)$ of the tangent
disc is
$$
(a-c)^2+(y-r)^2
= r^2-2ry+y^2\bigl((1-2c)^2+1\bigr)
\le r^2-2ry+2y^2 < r^2.
$$
Thus every basic neighbourhood of every point on the axis meets $F_+$.
A countable dense subset of $F_+$ is therefore dense in $X$. $\blacksquare$
