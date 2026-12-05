---
name: A circle map without a continuous real lift
status: lean
lean: TopologyByExample.DispersionDouble.circleMap_continuous_no_lift
order: 2
---
## Statement

Write $t(x)$ for the second coordinate of $x\in C$, in the defining
realisation of $C$ inside $\ell^2(\mathbb N,\mathbb R)\times\mathbb R$.
Thus $t(p)=0$ and $t(q)=1$. Let $[r]$ denote the class of a real number
$r$ in the circle $\mathbb R/\mathbb Z$, with its quotient topology.
The map $g:X\to\mathbb R/\mathbb Z$ given by
$$g(u_+(x))=[t(x)/2],\qquad g(u_-(x))=[-t(x)/2]$$
is continuous. There is no continuous $f:X\to\mathbb R$ with
$[f(z)]=g(z)$ for every $z\in X$.

## Proof

The two formulas agree at the common point over $p$, where both values are
$[0]$, and at the common point over $q$, where $[1/2]=[-1/2]$.
These are the only intersections of the two copies. Each formula is
continuous, so the finite closed cover by the two copies makes $g$
continuous on $X$.

Suppose $f$ were a continuous real lift. The continuous functions
$$x\longmapsto f(u_+(x))-t(x)/2,\qquad
x\longmapsto f(u_-(x))+t(x)/2$$
take values in $\mathbb Z$. Since $C$ is connected, each is constant.
Evaluation at $p$ shows that their constants are equal. Evaluation at
$q$ then gives
$$f(u_+(q))-1/2=f(u_-(q))+1/2.$$
But $u_+(q)=u_-(q)$, a contradiction. $\blacksquare$
