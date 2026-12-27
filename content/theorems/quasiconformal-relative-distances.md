---
name: 'A relative distance estimate for quasiconformal maps'
kind: general
status: lean
lean: TopologyByExample.exists_relative_distance_bound
---
## Statement

For each $K\ge1$ there is a $0<\delta\le1$ such that every $K$-quasiconformal
homeomorphism $h$ of the plane satisfies
$$
|z-a|\le\delta|b-a|\quad\Longrightarrow\quad
|h(z)-h(a)|\le\tfrac12|h(b)-h(a)|.
$$

Here the ring definition of $K$-quasiconformality means that the modulus of
each annular domain of finite modulus changes by a factor between $1/K$
and $K$. The modulus of a conformal copy of $1<|w|<R$, with $1<R<\infty$,
is $(\log R)/(2\pi)$. Either orientation
of the homeomorphism is allowed.

## Proof

*An upper bound.* An annulus separating $0,\zeta$ from $1,\infty$,
where $|\zeta|>1/2$, has modulus bounded by an absolute constant.
Indeed each pair has spherical distance at least a fixed $\eta>0$ in the
unit round sphere. Choose $\eta<\pi$. For a conformal parametrisation by
$1<|w|<R$, each image of a concentric circle separates the pairs. Its
spherical length is at least $\eta/2$. Otherwise it lies in an open
spherical ball of radius $\eta/2$, whose connected complement meets both
pairs, a contradiction.

In logarithmic coordinates $w=e^{t+i\theta}$ write $\rho$ for the spherical
length density of the parametrisation. Cauchy–Schwarz gives
$$
(\eta/2)^2\le\left(\int_0^{2\pi}\rho(t,\theta)\,d\theta\right)^2
\le 2\pi\int_0^{2\pi}\rho(t,\theta)^2\,d\theta.
$$
Integrating over $0<t<\log R$ bounds $(\eta/2)^2\log R$ by $2\pi$ times
the spherical area of the annulus, at most $8\pi^2$.

*Apply the bound.* When $a=b$ the conclusion holds at once. Otherwise
normalise by similarities in the two planes so that $a,h(a)$ become $0$
and $b,h(b)$ become $1$. If the normalised image of $z$ has modulus
greater than $1/2$, the image of $\delta<|w|<1$ separates the indicated
pairs. By the conformal classification of doubly connected domains
it is a finite annulus, since both complementary components on the
sphere are nondegenerate. Its modulus is at least
$\log(1/\delta)/(2\pi K)$. Choosing $\delta$ small enough contradicts
the upper bound. $\blacksquare$
