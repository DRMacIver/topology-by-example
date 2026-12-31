---
name: 'Shrinking around closed points in a collectionwise Hausdorff W-space'
kind: general
concerns:
  properties: [w-space, collectionwise-hausdorff, has-closed-point]
status: lean
lean: TopologyByExample.WSpace.separate_collectionwise
---
## Statement

In a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md), suppose every point specialises
to a [closed point](../properties/has-closed-point.md). If a closed
set $F$ misses $\overline{\{x\}}$, then $x$ and $F$ have disjoint
open neighbourhoods.

## Proof

Suppose otherwise. Take [decreasing sets](w-space-shrinking-obstruction.md)
$B_n$ eventually inside every neighbourhood of $x$, with each
$F\cap\overline{B_n}$ nonempty. Choose a closed point $y_n$ in this
intersection by specialising one of its points.

Each $z\in F$ can be separated from $x$ by disjoint open neighbourhoods.
Indeed, closed specialisations of $x$ and $z$ form a closed discrete pair,
and open sets containing these specialisations contain the original points.
Thus $z$ has a neighbourhood missing $\overline{B_n}$ for all large $n$.
Points outside $F$ have a neighbourhood missing every $y_n$.
Consequently $D=\{y_n:n\in\mathbb N\}$ is closed and discrete, since
one can remove the finitely many exceptional closed points other than
the point under consideration.

Choose a closed specialisation $p$ of $x$. The set $D\cup\{p\}$ is
closed and discrete since $p\notin F$. Expand it to pairwise disjoint
open neighbourhoods. The one at $p$ contains $x$ and its closure misses
$D$. But it contains some $B_n$, contradicting $y_n\in\overline{B_n}$. $\blacksquare$
