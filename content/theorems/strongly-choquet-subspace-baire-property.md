---
name: 'Strongly Choquet subspaces and the property of Baire'
kind: general
concerns:
  properties: [strongly-choquet, gdelta-diagonal, baire]
status: lean
lean: TopologyByExample.MeasureInterval.baire_property_remainder
---
## Statement

Let $X$ have a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md).
Every [strongly Choquet](../properties/strongly-choquet.md) subspace
$Y$ has the [property of Baire](../glossary/meagre-and-nowhere-dense.md) in $X$. In fact
$\overline Y\setminus Y$ is meagre in $X$.

## Proof

The empty subspace satisfies the conclusion. Otherwise fix a winning
strategy for the second player on $Y$, and write the diagonal as
$\bigcap_n D_n$ with each $D_n$ open in $X^2$.

*Constructing the levels.* Start with the single open set $X$
and the empty play. Each set on level $n$ carries a legal play of
length $n$ and meets $Y$. If $A$ is such a set, form possible children
by choosing $y\in W\cap Y$ with $W$ open in $X$, $W\subseteq A$ and
$W\times W\subseteq D_n$. Play $(y,W\cap Y)$ and let the strategy
reply $V$. Choose an open set $B$ of $X$ containing $y$ inside $W$
with $B\cap Y\subseteq V$. Use $B$ with this extended play as a
possible child. Thus every extension continues inside the last reply.

Choose a maximal family of these children with pairwise disjoint
traces on $Y$. This gives level $n+1$. Every open set meeting $Y$
meets one of its members in $Y$. Indeed, inductively such an open set
meets a parent in $Y$, and we can take $W$ inside the intersection.
If no chosen child met the open set in $Y$, this new child could
be added. Here maximality follows from the union of any chain of
admissible families being admissible.

*Following a branch.* Let $E_n$ be the union of level $n$ and
$X\setminus\overline Y$. Each $E_n$ is open and dense in $X$.
If $x\in\overline Y\cap\bigcap_n E_n$, then $x$ lies in just one
set at each level. Two such sets would have open intersection
through $x$, hence overlapping traces on $Y$. Since every child
lies in its parent, these sets give one infinite play. The winning
strategy gives $z\in Y$ in every marked neighbourhood. Both $x$
and $z$ lie in every corresponding $W$, so $(x,z)\in\bigcap_n D_n$
and $x=z$.

It follows that $\overline Y\setminus Y$ is contained in
$\bigcup_n(X\setminus E_n)$, a meagre set. The closed set
$\overline Y$ has the property of Baire, and so does $Y$. $\blacksquare$
