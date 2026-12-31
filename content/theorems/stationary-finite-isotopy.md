---
name: Making an isotopy stationary on finitely many fixed points
kind: general
concerns:
  properties: [metrizable, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.FixedPointIndex.Isotopy.stationary_finite
---
## Statement

Let $J_t$, $0\le t\le1$, be an isotopy of a metric space $X$ from
the identity. Let $S$ be a finite set of fixed points of $J_1$.
Suppose that for each $x\in S$ the whole track $t\mapsto J_t(x)$
lies in the image of some open embedding $e_x:\mathbb R^3\to X$.

There is an isotopy $K_t$ from the identity with $K_1=J_1$ and
$K_t(x)=x$ for every $t$ and every $x\in S$. Here both evaluations
of an isotopy and of its inverse are jointly continuous in time and
point.

## Proof

Each $u_x(t)=e_x^{-1}(J_t(x))$ is a loop. Contract it in its own
chart using the square
$$
 F_x(a,t)=u_x(0)+a(u_x(t)-u_x(0)).
$$
At each boundary parameter $(a,t)$ the points $e_x(F_x(a,t))$ are
pairwise distinct. Along three sides these are the original points
$x$, and along the remaining side they are the images $J_t(x)$
under one homeomorphism.

[Separate the squares](separating-squares.md) at equal parameters,
leaving all boundary values unchanged. The
[simultaneous lifting theorem](simultaneous-track-lifting.md) now
gives an isotopy $L_t$ from and to the identity carrying each $x$
to $J_t(x)$ at every time. Then $K_t=L_t^{-1}J_t$ has the required
properties. $\blacksquare$
