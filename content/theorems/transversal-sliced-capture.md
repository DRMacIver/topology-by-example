---
name: 'Cofinite capture for a subfamily of a maximal almost-disjoint family'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Sliced.allRowsAt
---
## Statement

Let $\mathcal F$ be a
[maximal almost-disjoint family](../glossary/almost-disjoint-family-and-tower.md)
of infinite subsets of $\mathbb N$. Suppose it has the following
thinning property. For distinct $B_n\in\mathcal F$ and infinite
$S_n\subseteq B_n$, there are infinite $W_n\subseteq S_n$ such that
each finite union of members of $\mathcal F$ misses some $W_n$ entirely.

For $C\subseteq\mathbb N$ put
$$
 \operatorname{supp}(C)=\{B\in\mathcal F:|C\cap B|=\infty\}.
$$
Suppose $\mathcal A\subseteq\mathcal F$ meets every infinite
support in infinitely many members. Isolate every natural number
except possibly $0$. A set containing $0$ is open if it almost
contains every $C$ meeting each $A\in\mathcal A$ finitely.

Then [cofinite capture on every row](transversal-all-rows.md)
holds at $0$.

## Proof

A set $C$ converges to $0$ exactly when it meets every member of
$\mathcal A$ finitely. For necessity use the complements of
$A\setminus\{0\}$ for $A\in\mathcal A$. Such a $C$ has finite support
disjoint from $\mathcal A$. It is covered modulo a finite set by
the union of its support. Otherwise the remainder would meet some
member of $\mathcal F$ infinitely by maximality.

Take infinite rows $R_i$ converging to $0$. Suppose every thinning
admits a set converging to $0$ and meeting all the thinned rows.
The set may depend on the thinning. If the union of the row supports
is finite, take the union of all the members in those supports.
It almost contains each row and converges by almost disjointness.

Otherwise choose distinct indices $i_n$ and distinct
$B_n\in\operatorname{supp}(R_{i_n})$. At each step the used indices
account for only finitely many members, so the choice can continue.
Thin the intersections $R_{i_n}\cap B_n$ to $W_n$ by hypothesis.
Keep all unmatched rows unchanged. Some converging $C$ meets every
$W_n$. Cover $C$ modulo a finite set by its support. For each
exception belonging to some $W_n$, add one member of $\mathcal F$
containing that exception. This gives a finite union meeting
every $W_n$, a contradiction. $\blacksquare$
