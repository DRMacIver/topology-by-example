---
name: The regular open sets are unchanged
order: 4
when: [large-open-sets]
status: lean
lean: TopologyByExample.CountableDeletion.regular_open_iff
references:
  - source: njamcul-pavlovic-2023-ideal-expansion
    locator: '§4, Theorem 2'
---
## Statement

Suppose every nonempty open set of $X$ is uncountable. A subset is regular
open in $X'$ if and only if it is regular open in $X$.

## Proof

Write $\operatorname{cl}'$ and $\operatorname{int}'$ for the operations
in $X'$. Whenever $V$ is open in $X$ and $V\setminus A$ is countable,
$V\subseteq\operatorname{cl}' A$. Indeed, at any point of $V$ a basic
neighbourhood in $X'$ contains an open neighbourhood in $X$ minus a countable
set. The intersection of this last open neighbourhood with $V$ is uncountable.

*From $X'$ to $X$.* For every $A$ open in $X'$ the two closures of $A$
coincide. If $x\in\operatorname{cl} A$ and $U$ is a neighbourhood of $x$
in $X'$, take an open neighbourhood $V$ in $X$ with $V\setminus U$
countable. Then $V\subseteq\operatorname{cl}' U$. Since $V$ meets $A$,
the refined open set $A$ meets $U$. Thus $x\in\operatorname{cl}' A$.
The reverse inclusion follows from refinement.

For every closed $F$ in $X$, the two interiors also coincide. A point of
$\operatorname{int}' F$ admits an open neighbourhood in $X$ contained in
$F$ except for countably many points, hence contained in
$\operatorname{cl}' F=F$. The reverse inclusion again follows from
refinement. Applying both equalities to a regular open set in $X'$ shows
that it is regular open in $X$.

*From $X$ to $X'$.* A regular open $A$ in $X$ is open in $X'$.
The two equalities give
$\operatorname{int}'\operatorname{cl}' A=\operatorname{int}\operatorname{cl} A=A$.
$\blacksquare$
