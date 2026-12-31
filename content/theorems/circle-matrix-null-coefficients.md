---
name: Integer combinations of the circle rows converging to zero are eventually trivial
kind: general
concerns:
  properties: [alpha-3]
status: lean
lean: TopologyByExample.Alpha.Torus.Matrix.eventually_zero
---
## Statement

For the [paired rows](circle-matrix-connected-rows.md), let
$w_n:I\to\mathbb Z$ have finite support for each $n$. If
$$
\sum_i w_n(i)v_i\longrightarrow 0\qquad\text{in } K,
$$
then $w_n=0$ for all sufficiently large $n$.

## Proof

Write $\chi_n(x)=\sum_i w_n(i)x(i)$ for $x\in K$. The union of
the supports is countable. For each fixed $x$, fullness supplies a
row $j$ such that $v_j(i)=x(i)$ throughout this union. By symmetry
$\chi_n(x)$ is the $j$th coordinate of the displayed sum, hence tends
to zero.

Use distance from zero in $\mathbb T$ as the norm. The closed sets
$$
E_m=\{x\in K:\|\chi_n(x)\|\le 1/8\text{ for all }n\ge m\}
$$
cover the compact Hausdorff space $K$. By the Baire category theorem
some $E_m$ contains a nonempty open set $U$. Finitely many translates
of $U$ cover $K$, and eventually the values of $\chi_n$ at all the
translating elements have norm at most $1/8$. By additivity,
$\|\chi_n(x)\|\le 1/4$ for every $x\in K$ once $n$ is large enough.

A nonzero coefficient $w_n(i)$ would give value $1/2$ on the element
supported at $i$ with coordinate $1/(2w_n(i))$ modulo one. Thus all
coefficients then vanish. $\blacksquare$
