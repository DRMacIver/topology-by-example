---
name: Commuting homeomorphisms force discreteness in Hausdorff spaces with half-space charts
kind: implication
hypotheses: [locally-euclidean-half-space, t2, abelian-homeomorphism-group]
conclusion: discrete
status: lean
lean: TopologyByExample.LocalModels.Variable.discrete_of_abelian
---
## Statement

A [Hausdorff](../properties/t2.md) space that is
[locally a Euclidean half-space](../properties/locally-euclidean-half-space.md)
and has an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
is [discrete](../properties/discrete.md).

## Proof

Suppose the space is not discrete. A chart at a nonisolated point has
positive dimension $n$. Its image contains a point with positive last
coordinate, so some point $x$ has an ordinary Euclidean chart of
dimension $n$.

Such a point can be moved by a homeomorphism fixing everything outside
any prescribed neighbourhood. To see this, centre coordinates at $x$
and take a closed ball of radius $r>0$ about $0$ inside the chart,
small enough to lie in the prescribed neighbourhood in these coordinates.
Choose $a\in\mathbb R^n$ with $0<\|a\|\le r/2$ and define on all of $\mathbb R^n$
$$
b(v)=\max\{0,1-\|v\|/r\}\,a,\qquad F(v)=v+b(v).
$$
The function $b$ is Lipschitz with constant at most $1/2$. For every
$w$, the contraction $v\mapsto w-b(v)$ has a unique fixed point,
so $F$ is bijective. Since
$\|F(v)-F(u)\|\ge\|v-u\|/2$, the inverse is continuous as well.

Now $F(0)=a$ and $F$ fixes every point outside the ball. Transport it
through the chart and extend by the identity. The copy of the closed
ball is compact and hence closed by Hausdorffness, so the chart and the
complement of the ball form an open cover on which both the map and
its inverse are continuous.

Choose such a homeomorphism $f$ moving $x$. Transporting the chart by
$f$ gives a Euclidean chart at $f(x)$, so another homeomorphism $g$
moves $f(x)$ while fixing $x$. Then $g(f(x))\ne f(x)=f(g(x))$,
contradicting commutativity. $\blacksquare$
