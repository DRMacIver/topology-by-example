---
name: Countable lower bounds in star-compact spaces
kind: general
concerns:
  properties: [star-compact]
status: lean
lean: TopologyByExample.NestedSides.lower
---
## Statement

In a [star-compact](../properties/star-compact.md) space let $\mathcal C$
be a nonempty chain of closed sets with nonempty interiors and empty
intersection, with $G\subseteq\operatorname{int}F$ whenever
$G\subsetneq F$ in the chain. Every sequence of members of
$\mathcal C$ has a strictly smaller common lower bound in $\mathcal C$.

## Proof

Let $(A_n)$ be such a sequence. Every member of $\mathcal C$ contains
a strictly smaller member, since the intersection is empty. Start
with $F_0=A_0$ and take $F_{n+1}$ in the chain strictly smaller than
both $F_n$ and $A_n$.

Then $\bigcap_n F_n\ne\varnothing$. Otherwise the open sets
$$U_0=X\setminus F_1,\qquad U_{n+1}=\operatorname{int}F_n\setminus F_{n+2}$$
cover the space, as one sees by taking for each point $x$ the least
$j$ with $x\notin F_{j+1}$. For $j>0$, we have
$x\in F_j\subseteq\operatorname{int}F_{j-1}$, so $x\in U_j$ in either
case. Members with indices differing by at least two are disjoint.
Thus the star of a finite selection with indices at most $m$ misses
$F_{m+2}$, contrary to star-compactness.

Take a point of $\bigcap_n F_n$ and a member $G$ of the chain omitting
that point. Each $A_n$ contains the point, so $G\subsetneq A_n$. $\blacksquare$
