---
name: Two shrinkings over a compact set in dimension at most one
kind: general
concerns:
  properties: [dim-at-most-one, compact]
status: lean
lean: TopologyByExample.TailDimension.boundedRefinements
---
## Statement

Let $K$ be a compact subset of a space $X$ of
[dimension at most one](../properties/dim-at-most-one.md).
Consider closed sets $D_F$ indexed by the finite subsets of $X$,
with empty intersection and $D_G\subseteq D_F$ whenever $F\subseteq G$.
Put
$$
C=\bigcap_F\bigcap_{V\text{ open},\ D_F\subseteq V}\overline V.
$$
Suppose that for each such family some $D_M$ misses
$\overline{K\cap C}$. Then every open neighbourhood assignment
$(U_x)_{x\in X}$ has a finite family of open sets refining it and
covering $K$, with no point of $X$ in more than two members.

## Proof

Given the assignment, set $D_F=X\setminus\bigcup_{x\in F}U_x$.
Form $C$ and choose $M$ as above. Shrink the open cover
$$
(U_x)_{x\in M},\quad X\setminus\overline{K\cap C}
$$
to an open cover $(W_x)_{x\in M},B$ of multiplicity at most two.
Then $D_M\subseteq B$ and $W=\bigcup_{x\in M}W_x$ contains $K\cap C$.

The compact set $K\setminus W$ misses $C$. Each of its points
therefore lies outside $\overline V$ for some open $V$ containing
some $D_F$. Finitely many of these exteriors cover $K\setminus W$.
Intersect the corresponding open sets $V$ with one another and with
$B$, obtaining an open set $E$ disjoint from $K\setminus W$.
Taking $N$ to be the union of $M$ and the finitely many indices
$F$ gives $D_N\subseteq E$.

Now shrink $(U_x)_{x\in N},E$ to an open cover $(V_x)_{x\in N},L$
of multiplicity at most two. Use the family
$$
(V_x)_{x\in N},\qquad (L\cap W_y)_{y\in M}.
$$
It refines the assignment and covers $K$ since $K\cap L\subseteq W$.
Outside $L$ only the first group occurs. Each point of $L$ lies
in at most one $V_x$, and since $L\subseteq B$ it lies in at most
one $W_y$. $\blacksquare$
