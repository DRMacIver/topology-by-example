---
name: 'A sign change between exterior components at two scales'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.Displacement.barrier_pair
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
and let $f:K\to K$ be continuous without fixed points. Suppose
[displacement data](planar-displacement-scale.md) $a,R,A$ exist.
Write $U_t=\{z:\operatorname{dist}(z,K)<t\}$ and $E_t$ for its
[exterior component](planar-exterior-component.md). Fix
$0<\eta\le r<t\le R$ and take the
[normalised arguments](planar-exterior-arguments.md) $L_p$ outside
$U_\eta$.

There are $x,y\in K$ with $|x-y|<2t$ such that, writing $p=f(x)$,
$p'=f(y)$ and $g(z)=|L_p(z)-L_{p'}(z)|-1/4$, the following
*radial test conditions* hold for every $b\ge r$ with $|p-p'|\le b$.

- The function $g$ is continuous on the plane.
- If $z\notin U_\eta$ and $|z-p|\ge\min(a,b)$ then $g(z)\ne0$.
- For $b\le s\le1$, $g<0$ on $E_s$.
- For every $\rho\in[2a,3a]$ the circle of radius $\rho$ about $p$
  meets both $K$ and $E_r\cap\{g>0\}$.

## Proof

*Choosing the test.* The frontier of $E_r$ lies in $\overline{U_r}$,
so the open $t$-balls centred on $K$ cover it. Since $E_r$
misses $U_\eta$, the [overlap obstruction](planar-overlap-obstruction.md)
gives $z\in\partial E_r$ and $x,y\in K$ within $t$ of $z$ such
that $g(z)\ge0$. The function $g$ is continuous. Since
$|x-y|<2t\le2R$, one has $|p-p'|<a$. Also $|z-p|>3a$ since
$|x-p|\ge8a$ and $t\le a/16$. Fix any $b$ as in the statement.

*The signs.* The [acute angle argument](planar-exterior-sign.md)
gives $g(w)\ne0$ outside $U_\eta$ whenever $|w-p|\ge\min(a,b)$.
In particular $g(z)>0$. At the normalising point $o$ the sign
is negative. Each $E_s$ with $b\le s\le1$ is connected, contains
$o$ and consists of points at distance at least $s$ from $K$.
The sign therefore stays negative on $E_s$.

*The circles.* The circle meets $K$ by connectedness since both
$p$ and $x$ belong to $K$ and $|x-p|\ge8a$. On $E_r$ the continuous
function
$$
 w\longmapsto \min\{g(w),|w-p|-\rho\}
$$
is negative at $o$ and positive at $z$. At any zero, $|w-p|\ge\rho$,
so $g(w)\ne0$. The minimum can be zero only with $g(w)>0$ and
$|w-p|=\rho$. $\blacksquare$
