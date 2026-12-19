---
name: "A dimension bound on compact sets of closed points"
kind: general
concerns:
  properties: [dim-at-most-one, compact, t2]
status: lean
lean: TopologyByExample.CurveTests.dim_of_closed_points
---
## Statement

Suppose distinct closed points of $X$ have disjoint open
neighbourhoods. Let $K$ be a compact subset of $X$ consisting of
closed points. Assume each $x\in\overline K$ has a closed
specialisation, meaning a point $y\in\overline{\{x\}}$ with
$\{y\}$ closed. If the [covering dimension](../properties/dim-at-most-one.md)
satisfies $\dim X\le n$ then $\dim K\le n$ for each
nonnegative integer $n$.

## Proof

Fix $x\in\overline K$ and a closed specialisation $y$.
If $y\notin K$, separate $y$ from each point of $K$ by disjoint open
neighbourhoods. Finitely many of the neighbourhoods on the $K$ side
cover $K$. The intersection of the corresponding neighbourhoods of
$y$ misses $K$ but contains $x$, which is impossible.
Thus $y\in K$.

Extend each member of a finite open cover of $K$ to a relatively open
set in $\overline K$. The extensions cover $\overline K$, since
covering $y$ also covers $x$. The dimension bound passes to this
closed subspace by extending the opens to $X$, adding the complement
of $\overline K$, shrinking the cover to multiplicity at most $n+1$
and restricting it. Restrict once more to $K$. $\blacksquare$
