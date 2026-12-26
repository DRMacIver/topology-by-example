---
name: Unbounded covering dimension of half-cylinder remainders over cubes
kind: general
concerns: {properties: [finite-dimensional, dim-at-most-one]}
status: lean
lean: TopologyByExample.HalfCylinder.not_coveringDimLe
---
## Statement

Let $I=[0,1]$ and $d\ge 1$. For $H(I^d)=[0,\infty)\times I^d$,
the [Stone–Čech remainder](../glossary/stone-cech-compactification.md)
$R(I^d)=\beta H(I^d)\setminus H(I^d)$ has
[covering dimension](../properties/finite-dimensional.md) at least $d$.

## Proof

By the [lower bound from the cross section](half-cylinder-dimension-lower.md)
it suffices to prove that $I^d$ has dimension at least $d$.
Cover $I^d$ by the $d+1$ open sets
$$
U_i=\{x:x_i>0,\ x_j<1\text{ for }j<i\}\quad(1\le i\le d),
\qquad U_{d+1}=\{x:x_j<1\text{ for all }j\}.
$$
A point with some coordinate equal to $1$ belongs to $U_i$ for the
first such coordinate $i$.

Let $(V_i)$ be any open shrinking still covering the cube. Put
$f_i(x)=\operatorname{dist}(x,I^d\setminus V_i)$ and
$g_i=f_i-\sum_{j>i}f_j$ for $i\le d$. Each $V_i$ is proper, so the
distance functions are continuous and $f_i$ is positive exactly on $V_i$.
On $x_i=0$ we have $g_i\le 0$. On $x_i=1$ all $f_j$ with $j>i$
vanish, so $g_i\ge 0$.

By Brouwer's fixed point theorem the continuous map with coordinates
$$
x\longmapsto\min(1,\max(0,x_i-g_i(x)))
$$
has a fixed point. The face inequalities force every $g_i$ to vanish
there, even for boundary coordinates. Thus $f_i=\sum_{j>i}f_j$ for
$1\le i\le d$. If $f_{d+1}=0$ then all $f_i$ vanish, contrary to
coverage. Hence every $f_i$ is positive there. The shrinking has
multiplicity $d+1$, as required. $\blacksquare$
