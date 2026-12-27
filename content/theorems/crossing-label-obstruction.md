---
name: No compatible labels across a separating level
kind: general
concerns:
  properties: [compact, metrizable]
status: lean
lean: TopologyByExample.Gate.no_crossing_of_pointwise_finite
---
## Statement

Let $P=[0,\infty)^{\mathbb N}$ in the product topology and let
$z:P\times[0,1]\to\mathbb R$ be continuous with $z(x,0)=0$ and
$z(x,1)=1$. Write $C=z^{-1}(1/2)$.

There is no sequence of functions $u_i:P\times[0,1]\to\mathbb R$,
each continuous at every point of $C$, satisfying the following
conditions at each $w=(x,t)\in C$.

* Only finitely many $u_i(w)$ are nonzero, and some $u_i(w)=1$.
* If $u_i(w)>0$, then $i>\max\{1,x_0,x_1\}$.
* If $i<j$ and $u_i(w),u_j(w)>0$, then $j>x_i$.

## Proof

Suppose such functions exist. For $w=(x,t)$ put
$$
p_0(w)=1-x_0,\qquad p_j(w)=2x_0u_{j+1}(w)\quad(j\ge1).
$$
They are continuous at each point of $C$, and at any such point only
finitely many reach $1/2$. For $x_0<1/2$ the first weight exceeds
$1/2$. For $x_0\ge1/2$ take a label $i$ with $u_i(w)=1$.
Then $i\ge2$ and $p_{i-1}(w)\ge1$.

Positivity of $p_j(w)$ implies $x_0<j+1$, by the formula for $p_0$
or the bound on the original labels. If $i<j$ and both $p_i,p_j$
are positive, the original bound on $x_1$ gives $x_{i+1}<j+1$ when
$i=0$. For $i>0$ the same inequality follows from the simultaneous
positivity of $u_{i+1},u_{j+1}$. Since $p_0=1$ on $x_0=0$, these
functions contradict the
[threshold label obstruction](threshold-crossing-labels.md).
$\blacksquare$
