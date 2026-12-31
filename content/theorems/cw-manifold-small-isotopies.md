---
name: Small fixed-point-free isotopies of differentiable manifolds
kind: general
concerns: {properties: [compact, connected, cw-complex, topological-manifold, euler-characteristic-zero, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.small_isotopy_of_isManifold
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md) real $C^1$ manifold without
boundary, with a [CW structure](../properties/cw-complex.md) and a
compatible metric $d$. Suppose its
[Euler characteristic is zero](../properties/euler-characteristic-zero.md).

For every $\varepsilon>0$ there is an isotopy $H_t$ starting at the
identity such that
$$
0<d(H_t(x),x)<\varepsilon\qquad (0<t\le 1,\ x\in X).
$$
Here each $H_t$ is a homeomorphism of $X$, and both $H_t(x)$ and
$H_t^{-1}(x)$ vary continuously with $(t,x)$.

## Proof

We shall use a [small fixed-point-free map](cw-manifold-small-maps.md)
to choose a direction in each of a finite collection of coordinate
balls. The main point is to keep steps in different charts from
cancelling one another.

*Comparing charts.* Choose finitely many charts $e_i$ and compact
subsets $K_i$ of their domains covering $X$. For each $b\in X$ choose
one of these charts $e_b$ with $b$ in its compact subset.

At each $x$ fix a reference chart $R$ about $x$. There is a
neighbourhood $U_x$ such that for every $b\in U_x$ the charts $R,e_b$
are defined throughout $U_x$ and some linear map $A$ satisfies
$$
\|R(z')-R(z)-A(e_b(z')-e_b(z))\|
 \le \tfrac18\|R(z')-R(z)\|\qquad(z,z'\in U_x).
$$
Indeed, shrink the neighbourhood to miss every $K_i$ not containing
$x$. For each remaining chart take the derivative of $R\circ e_i^{-1}$
at $e_i(x)$. Continuous differentiability makes the error in a secant
estimate arbitrarily small compared with $\|e_i(z')-e_i(z)\|$,
by integrating the derivative on a line segment in a small coordinate
ball. The inverse change of coordinates is locally Lipschitz. Since
the list is finite, shrinking once more gives the asserted bound.

*Testing a step.* By a Lebesgue number for the interiors of the $U_x$,
choose a continuous fixed-point-free $f$ so close to the identity that
each $y$ and $f(y)$ lie in the interior of a common $U_x$. In particular
$$
v_b=e_b(f(b))-e_b(b)
$$
is defined and nonzero for every $b$.

Fix $y$ and take the corresponding $U_x$ and $R$. Write
$w_b=R(f(b))-R(b)$ near $y$. Choose a norm-one linear functional
$L$ with $L(w_y)=\|w_y\|$. On a sufficiently small neighbourhood
$W_y$ of $y$ we have $b,f(b)\in U_x$ and
$L(w_b)>\|w_b\|/2$.

Suppose that $b,z,z'\in W_y$ and
$e_b(z')-e_b(z)=a v_b$ for some $a>0$. Put $D=R(z')-R(z)$.
Applying the two secant estimates with the same $A$ gives
$$
\|D-a w_b\|
 \le \|D-a A v_b\|+a\|A v_b-w_b\|
 \le \tfrac18(\|D\|+a\|w_b\|).
$$
It follows that $\|D\|\le 2a\|w_b\|$ and
$L(D)>a\|w_b\|/2-3a\|w_b\|/8>0$.
Thus $L\circ R$ increases strictly on every such step.

*Realising the steps.* Choose $\delta>0$ such that each ball of
radius $\delta$ in $X$ lies in some $W_y$. In the chart $e_b$ take
a closed coordinate ball with centre $c=e_b(b)$ and radius $r>0$
whose inverse image has diameter less than $\delta/3$. Use in this
chart the isotopy
$$
u\longmapsto u+t\max(0,r-\|u-c\|)\frac{v_b}{2\|v_b\|}.
$$
The added term has Lipschitz constant at most $1/2$. Given the
image, subtracting this term from it defines a contraction in the
unknown preimage. Its unique fixed point depends continuously on
the image and on $t$, by the uniform contraction bound. These
homeomorphisms fix the complement of the open ball, so they extend
by the identity to $X$.

Take finitely many such balls whose interiors cover $X$. Compose
their isotopies in any fixed order, using the same time $t$ in all
of them. For sufficiently small $t$, uniformly over $X$, every
partial composition moves every point less than $\delta/3$. Thus
all the steps starting at a given point and all the centres of
balls that move it along the way lie in one $W_y$. At positive
time every nonstationary step strictly increases the same function
$L\circ R$. There must be such a step, since otherwise the initial
point stays put even at a step whose open ball contains it.

By compactness and continuity we may shorten the time interval
further so that the final composition moves every point less than
$\varepsilon$ throughout. Rescaling this interval to $[0,1]$ gives
the required isotopy. $\blacksquare$
