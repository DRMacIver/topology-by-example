---
name: 'Moving a point while fixing finitely many matches'
order: 11
status: lean
lean: TopologyByExample.VerticalBernstein.Mode.interpolate
---
## Statement

Allow all motions, or require $z\circ g=cz$ for a fixed $c\ne 0$.
Fix a finite table of input-output pairs obeyed by an allowed motion
$f$. At any fresh input $u$, arbitrarily small changes of $f$ among
allowed motions fitting the table can give $f(u)$ any value sufficiently
nearby, in the prescribed fibre in the second case. The same holds for
$f^{-1}$ at a fresh output.

## Proof

Write $x=f(u)$ and let $A$ be the table outputs. For $t\in\mathbb C$
put
$$
 L_t(z,v,w)=t^2z+tv+w,\qquad
 P_t(y)=\prod_{a\in A}(L_t(y)-L_t(a)).
$$
Since $x\notin A$, each factor at $x$ is a nonzero polynomial in $t$.
Choose distinct $s,t$ with $P_s(x)P_t(x)\ne 0$.
For $d\in\ker L_t$ the shear
$$
 y\longmapsto y+\lambda P_t(y)d
$$
fixes $A$ pointwise and has inverse obtained by changing the sign of
$\lambda$. Both are polynomial. They converge to the identity on compact
sets as $\lambda\to0$.

In the unrestricted case first correct the first coordinate along
$(1,0,-t^2)$. Correct the other two along $(0,1,-t)$ and $(0,1,-s)$,
using $P_t$ and $P_s$ respectively. These directions span the vertical
plane since $s\ne t$. At each step divide the desired scalar displacement
by the corresponding polynomial value at the current point. This
denominator stays away from zero for small displacements, and each
coefficient tends to zero. Postcompose $f$ with the resulting shears.
In the prescribed fibre omit the first step.

For the inverse, interchange inputs and outputs and replace $c$ by
$c^{-1}$ in the restricted case. Inversion is continuous in the
[topology on motions](motions.md). $\blacksquare$
