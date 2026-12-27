---
name: A product of rays in every neighbourhood of the apex
kind: general
concerns:
  properties: [fixed-point-property, weakly-infinite-dimensional]
  spaces: [gate-space, punctured-gate-space]
status: lean
lean: TopologyByExample.Gate.rays_retract
---
## Statement

Let $o$ be the apex of the [gate space](../spaces/gate-space/index.md).
If $U\subseteq X$ and $U\cup\{o\}$ is a neighbourhood of $o$, then
$P=[0,\infty)^{\mathbb N}$ is a retract of $U$.

## Proof

Choose $0<a\le1$ so small that the whole level $r=a$ lies in $U$.
Indeed, all coordinates in the defining embedding are bounded by $r$
and a basic neighbourhood of the origin restricts only finitely many
of them.

Put $d=r-rh$. For $d>0$ the parameter $x=p(b)$ can be recovered
continuously, since the coordinates encoding $b$ are multiplied by
$d$. Define a map $R:U\to P$ by
$$
R_i=\max(0,2d/a-1)\,x_{i+1}
$$
when $d>0$, giving it value zero on the trunk and at the apex
if present. It is continuous there since it vanishes for $d<a/2$.

For $y\in P$ take the point of radius $a$ and height zero over
$b=s(0,y_0,y_1,\ldots)$, using the
[canonical section](../spaces/rigid-parameter-space/index.md).
It is allowed because $x_0=0$. This is a continuous section of $R$.
$\blacksquare$
