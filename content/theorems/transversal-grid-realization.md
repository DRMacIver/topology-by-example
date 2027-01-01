---
name: 'Realising finite-intersection tests as convergence in a product'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy, indiscrete]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Transversal.Grid.models_large_pi
---
## Statement

Write $\mathfrak b$ for the [bounding number](bounding-dominating-splitting-numbers.md).
Let $X=\prod_{i\in I}X_i$ be nonempty with at least $\mathfrak b$
factors that are [not indiscrete](../properties/indiscrete.md).
Let $R$ be nonempty and countable, and let $\mathcal E$ be a family
of at most $\mathfrak b$ subsets of $D=R\times\mathbb N$.

There are a point $x\in X$ and an injection $p:D\to X$ such that for
every $A\subseteq D$,
$$
 p[A]\longrightarrow x
 \quad\Longleftrightarrow\quad
 A\cap E\text{ is finite for every } E\in\mathcal E.
$$
Here a set converges to $x$ if every neighbourhood of $x$ contains
all but finitely many of its points.

## Proof

Adjoin the singletons of $D$ as tests. They do not change the condition
on $A$, and [uncountability of $\mathfrak b$](bounding-number-bounds.md)
leaves the size bound unchanged. Assign the tests distinct coordinates
among the non-indiscrete factors. At the coordinate $i$ assigned to $E$
choose points $x_i,y_i$ and an open set $U_i$ containing $x_i$ and
missing $y_i$. Put
$$
 p(d)_i=\begin{cases}y_i&d\in E,\\ x_i&d\notin E.\end{cases}
$$
Fill every other coordinate with a fixed value common to $x$ and all
$p(d)$. The singleton tests make $p$ injective.

If $p[A]$ converges to $x$, pull $U_i$ back by the projection. The
points of $p[A]$ outside this neighbourhood are exactly $p[A\cap E]$,
so $A\cap E$ is finite. Conversely, a basic neighbourhood of $x$
restricts finitely many coordinates. Outside it one can find only
images of points in the union of the corresponding finitely many
intersections. $\blacksquare$
