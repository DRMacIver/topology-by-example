---
name: Confining a shear to a neighbourhood of its prescribed tracks
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cubical.Adjustment.shear
---
## Statement

A map is *given by finitely many affine formulas* if there is a
finite list of affine maps such that at each point the value is
given by one of the maps on the list.

Let $v\in\mathbb R^n$ and let $a\colon\mathbb R^n\to[0,\infty)$
be continuous and given by finitely many affine formulas.
Suppose $a(x+tv)=a(x)$ for every $x$ and every $t\in\mathbb R$.
Let $K$ be [compact](../properties/compact.md) and $O$ open with
$$
\{x+tv:x\in K,\ 0\le t\le a(x)\}\subseteq O.
$$
There is a homeomorphism $g$ of $\mathbb R^n$, given by finitely
many affine formulas and supported in a compact subset of $O$,
such that $g(x)=x+t_xv$ with $0\le t_x\le a(x)$ for every $x$
and $t_x=a(x)$ on $K$.

## Proof

If $K$ is empty the identity suffices. Otherwise choose a positive
upper bound $M$ for $a$ on $K$. The prescribed tracks form a compact
set, being the image of the closed subset $t\le a(x)$ of
$K\times[0,M]$. Cover it by finitely many open cubes $B(c,r)$ in
the maximum norm with $\overline B(c,2r)\subseteq O$.

Take $b$ to be the maximum of zero and the functions
$M(2-\|x-c\|_\infty/r)$ for these cubes. Then $b\ge M$ along the
tracks and $b$ vanishes outside a compact subset of $O$.
Put $d=\min(a,b)$. This continuous function is given by finitely
many affine formulas, since each maximum and minimum selects one
of its arguments.

Such a function is Lipschitz. On a line segment, discard duplicate
restrictions of the formulas and cut at all the points where two
remaining formulas agree. There are only finitely many cuts.
On each intervening interval continuity forces a single formula
to apply, including at its ends. Thus the largest norm of the
linear parts bounds the Lipschitz constant on every segment.

Take an integer $N>0$ large enough that $x\mapsto d(x)v/N$
has Lipschitz constant $c<1$. The map $f(x)=x+d(x)v/N$ is a
homeomorphism. Indeed for each $y$ the contraction
$x\mapsto y-d(x)v/N$ has a unique fixed point, and the inverse
is Lipschitz with constant at most $(1-c)^{-1}$.

Set $g=f^N$. Composition preserves the finite list condition by
taking all composites of formulas. The support stays in the same
compact set. Each step advances by at most $a(x)/N$ in the
parameter along $v$, since $a$ is constant along this line.
For $x\in K$ each step advances by exactly $a(x)/N$, since the
part of the track reached so far still has $b\ge M$. $\blacksquare$
