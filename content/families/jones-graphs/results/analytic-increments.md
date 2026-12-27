---
name: 'Small analytic changes of a motion'
order: 41
status: lean
lean: TopologyByExample.JonesAdditive.Motion.grow
---
## Statement

Use the [bound](../../bernstein-colors/results/interpolation.md) on
real functions given by a common upper bound on the Lipschitz
constant on the line and the modulus of a holomorphic extension on
$|\operatorname{Im}z|<1/2$.

Write a [motion](linear-laws.md) $H$ as $(h,b)$, so that
$H(x,y)=(h(x),h'(x)y+b(x))$. A *step of size* $d$ from $H$
to another motion means that the changes in both $h$ and $b$
have bound $d$.

Suppose $H$ is a step of size $c$ from the identity, $c+d\le1/2$,
and $u,v$ have bound $d$. Then $(h+u,b+v)$ gives a motion one step
of size $d$ from $H$, with vertical slope $h'+u'$.

## Proof

The displacement $h+u-\mathrm{id}$ has bound $c+d$ by addition.
It is real analytic, and its derivative has modulus at most $1/2$
by the Lipschitz bound. Thus $h+u$ has derivative at least $1/2$.
It is strictly increasing and onto, since the displacement is
bounded. The vertical shift $b+v$ is continuous. Taking the
derivative of the new horizontal map gives the asserted slope.
$\blacksquare$
