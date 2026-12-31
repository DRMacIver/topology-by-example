---
name: Isolating fixed points of a map with finitely many local affine formulas
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.FixedPointIndex.Sweep.final_shift
---
## Statement

Equip $E=\mathbb R^m\times\mathbb R$ with the maximum norm and
put $D=[-1,1]^m\times[0,1]$. Suppose $f$ is a homeomorphism of
$E$ and at each of its fixed points in $D$ there is a neighbourhood
on which $f$ takes its values from finitely many affine formulas.
Thus on such a neighbourhood there are affine maps $a_1,\ldots,a_k$
with $f(x)\in\{a_1(x),\ldots,a_k(x)\}$ at each $x$.

For every $\varepsilon>0$ there is a homeomorphism $L$ of $E$
moving each point by less than $\varepsilon$ and fixing every
point of norm at least two, such that $Lf$ has only finitely
many fixed points in $D$ and is affine near each of them.

## Proof

Cover the [compact](../properties/compact.md) set of fixed
points in $D$ by finitely many such open neighbourhoods,
shrinking them to ensure $\|f(x)\|<3/2$ throughout their
union $U$. On $D\setminus U$ the displacement is bounded below
by some $a>0$. On $U$ the map $d(x)=x-f(x)$ takes its values
from a finite list of distinct affine formulas $b_i$.

Avoid the images of the singular $b_i$ and the sets
$$
b_i\bigl(\{x:b_i(x)=b_j(x)\}\bigr)\qquad(i\ne j).
$$
These are empty or proper affine subspaces. Their complement
is dense, so it contains a vector $v$ of norm less than
$\min(\varepsilon,a,1/4)$. Each equation $b_i(x)=v$ has
at most one solution. At a point of $U$ with $d(x)=v$
there is just one possible formula, and continuity excludes
all the others on a neighbourhood.

Let $L(y)=y+\theta(\|y\|)v$, where $\theta$ is one up to
$3/2$, decreases linearly to zero at two and stays zero.
The perturbation has Lipschitz constant at most $2\|v\|<1$,
so $L$ is a homeomorphism by the contraction mapping theorem.
Any fixed point of $Lf$ in $D$ lies in $U$, where the equation
is exactly $d(x)=v$. The conclusion follows. $\blacksquare$
