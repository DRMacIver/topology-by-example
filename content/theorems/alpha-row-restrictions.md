---
name: 'Cofinite row ideals are exactly the domains of eventual boundedness'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.rows_iff
---
## Statement

For $F\subseteq\mathbb N^{\mathbb N}$ put
$$
 \mathcal B(F)=\{E\subseteq\mathbb N\mid
 \exists g\in\mathbb N^{\mathbb N}\ \forall f\in F,\
 \{n\in E\mid g(n)<f(n)\}\text{ is finite}\}.
$$
Thus $E\in\mathcal B(F)$ exactly when the restrictions of the
functions in $F$ to $E$ have a common
[eventual upper bound](bounding-dominating-splitting-numbers.md).

A family $B\subseteq\mathcal P(\mathbb N)$ occurs as the
[cofinite ideal of a converging array](alpha-triple-tails.md)
in some space if and only if $B=\mathcal B(F)$ for some $F$.
The rows may overlap or repeat.

## Proof

*From a bound to a display.* For $B=\mathcal B(F)$ we can even
[display $(B,B,B)$](alpha-triple-tests.md). Use the
[construction by partial graphs](alpha-row-choices.md). For each
$f\in F$ include all functions $h$ with $h(n)\le f(n)$ for every
$n$. If $g$ bounds $F$ on $E$ eventually, take all positions
$k\ge g(n)$ on rows $n\in E$ and none elsewhere. These choices
avoid each $h$, since $h(n)=k+1$ there requires $f(n)>g(n)$.

Conversely, suppose avoiding choices give even one position $k_n$
on each row in $E$. Extend $n\mapsto k_n$ to a function $g$ on
$\mathbb N$. For each $f\in F$, put $h(n)=g(n)+1$ where $n\in E$
and $g(n)<f(n)$, and zero elsewhere. Avoidance of this $h$ gives
the required eventual bound. The three ideals agree by nesting.

*From an array to bounds.* Let $(s_n)$ converge row by row to $x$.
Give the points of $\bigcup_n s_n$ distinct natural number codes
$c(y)$. For each neighbourhood $U$ of $x$ put
$$
 f_U(n)=\max\bigl(\{0\}\cup c[s_n\setminus U]\bigr).
$$
The maximum exists by row convergence. Take $F$ to consist of
all these functions.

If $A$ converges to $x$ and almost contains $s_n$ for each $n\in E$,
set $g(n)=\max(\{n\}\cup c[s_n\setminus A])$ there and zero elsewhere.
A violation $g(n)<f_U(n)$ on $E$ gives a point of $A\setminus U$
with code greater than $n$. Even for repeated rows only finitely
many $n$ can occur, since $A\setminus U$ is finite.

Conversely, given an eventual bound $g$ on $E$, retain from $s_n$
for $n\in E$ all points with code greater than $g(n)$. This loses
only finitely many points per row. For each $U$ the retained union
misses $U$ only at points from the finitely many rows where
$g(n)<f_U(n)$, with finitely many such points per row. Thus it
converges to $x$. $\blacksquare$

## Orthogonals

For any family $\mathcal J$ of subsets of $\mathbb N$,
$$
 \mathcal J^\perp
 =\mathcal B\bigl(\{f\mid\{n\mid f(n)\ne0\}\in\mathcal J\}\bigr).
$$
Indeed, zero bounds these functions eventually on each member of
the [orthogonal](transversal-single-ideal.md). If $E$ meets some
$Z\in\mathcal J$ infinitely, any proposed bound $g$ fails for the
function equal to $g+1$ on $Z$ and zero elsewhere. In particular,
every Fréchet ideal has this form since it equals its double
orthogonal. $\blacksquare$

More generally one can [test a proposed ideal by assigning bounds
to its members](alpha-row-assignment.md). When $\mathfrak b=\mathfrak d$
there is also a [criterion by increasing chains of Fréchet ideals](alpha-row-chains.md).
