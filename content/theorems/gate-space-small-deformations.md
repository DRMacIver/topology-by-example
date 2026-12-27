---
name: Small deformations off the apex of a gate space
kind: general
concerns:
  properties: [metrizable, second-countable]
status: lean
lean: TopologyByExample.GateSpace.supported
---
## Statement

Form the [gate space](../spaces/gate-space/index.md) $X(B,p)$ over
a nonempty second countable metrizable space $B$ with continuous
$p:B\to[0,\infty)^{\mathbb N}$. Every neighbourhood of the apex
supports a homotopy of the identity whose last map misses the apex.
Thus the apex is [homotopically unstable](unstable-point-local-invariance.md).

## Proof

Fix a neighbourhood of the apex. Choose $u>0$ so small that $7u\le1$
and all points of radius at most $7u$ lie in the neighbourhood.
Choose a label $K$ with $uK>1$. We construct the last map first.

Write $x=p(b)$ for the parameters, $r$ for radius, $h$ for height
and $\lambda_i$ for the unscaled labels. For $2\le n\le6$ let
$$
s_n=\min\{1,\max\{0,n-r/u\}\}.
$$
As the radius decreases from $6u$ to $u$, these functions rise one
at a time from zero to one, beginning with $s_6$. Set
$$
\begin{aligned}
q&=\min\{1,(1+s_6)h+s_3\},\\
d&=\min\{r,(1+K+x_K)^{-1}\},\\
z&=s_6\min\{1,2-2h\},\\
\rho&=(1-s_2)((1-z)r+zd)+s_2u,\\
\mu_i&=\max\{(1-s_4)\lambda_i,s_5\mathbf 1_{\{i=K\}}\}.
\end{aligned}
$$
Take the point with radius $\rho$, height $q$, base $b$ and labels
$\mu_i$. For $r\ge6u$ this is the original point. For $r\le u$ it is
the trunk point of radius $u$. The new radius is always positive and
at most $\max\{r,u\}$.

When $q<1$ we have $h<1$ and $s_2=0$, so the radius has not increased.
Suppose $0<q<1$. Then $r>u$. Any surviving old label came from an
intermediate height, since $s_4<1$ forces $s_3=0$. If $s_5>0$ then
$s_6=1$ and $h<1/2$, so $z=1$ and $\rho=d$. The zeroth parameter,
every old active label $i$ and its parameter $x_i$ are all less than
$K$ by the old radius bounds. Thus the new label is allowed and
compatible with all surviving labels. A label of value one persists
until $s_4>0$, when $s_5$ is already one.

The formula is constant near the apex. At positive radius the term
$zd$ is continuous even at the trunk, since it is bounded by $z$.
The base is continuous wherever $q<1$. At intermediate output heights
the old labels occur with coefficient $1-s_4$. If the coefficient
is positive the old height is intermediate, and if it vanishes the
products are continuous by boundedness. The encoding suppresses
labels at the two endpoint heights. This proves continuity.

Finally let $v(r)$ be zero on $r\le6u$, one on $r\ge7u$ and linear
between. Scale the original point down by the factor $v(r)$ and
then reverse the same scaling of its new image, using the original
radius $r$ in both factors. The two scaled points agree since either
the factor is zero or the new map fixes the point. The homotopy stays
within the prescribed neighbourhood wherever it moves a point.
$\blacksquare$
