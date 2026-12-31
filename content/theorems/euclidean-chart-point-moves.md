---
name: A point with a Euclidean chart in a Hausdorff space can be moved inside any neighbourhood
kind: general
concerns:
  properties: [t2, locally-euclidean-half-space]
status: lean
lean: TopologyByExample.LocalModels.At.move
---
## Statement

Let $X$ be a [Hausdorff](../properties/t2.md) space and let $x\in X$ have an
open neighbourhood homeomorphic to an open subset of $\mathbb R^n$ for some
$n\ge1$. For every neighbourhood $U$ of $x$ there is a homeomorphism
$f\colon X\to X$ with $f(x)\ne x$ and $f(y)=y$ for every $y\notin U$.

## Proof

Centre coordinates at $x$. Take a closed ball of radius $r>0$ about $0$
inside the image of the chart, small enough to correspond to a subset of $U$.
Choose $a\in\mathbb R^n$ with $0<\|a\|\le r/2$ and define on all of $\mathbb R^n$
$$
b(v)=\max\{0,1-\|v\|/r\}\,a,\qquad F(v)=v+b(v).
$$
The function $b$ is Lipschitz with constant at most $1/2$. For every
$w$, the contraction $v\mapsto w-b(v)$ has a unique fixed point,
so $F$ is bijective. Since
$\|F(v)-F(u)\|\ge\|v-u\|/2$, the inverse is continuous as well.

Now $F(0)=a$ and $F$ fixes every point outside the ball, so $F$ maps the
ball onto itself. Transport it through the chart and extend by the identity.
The copy of the closed ball is compact and hence closed by Hausdorffness, so
the domain of the chart and the complement of the copy form an open cover of
$X$. On each of these sets both the map and its inverse are continuous.
$\blacksquare$
