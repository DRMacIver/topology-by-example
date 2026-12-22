---
name: Finite intersections with the rows
order: 1
status: lean
lean: TopologyByExample.GenericTails.compact_iff
---
## Statement

A subset $K$ is compact if and only if $K\cap R_i$ is finite
for every $i\in\mathbb N$.

## Proof

Suppose $K$ is compact and fix a row $R_i$. For $n\in\mathbb N$
the sets
$$
U_n=X\setminus\{(i,j):j>n\}
$$
are open since they contain $T_{i+1}$. They increase to the whole
space, so some $U_n$ contains $K$. Thus the column indices in
$K\cap R_i$ are bounded by $n$.

Conversely, suppose all the intersections are finite. The empty
set is compact, so take $K$ nonempty. From a cover of $K$ by
open sets in $X$ choose a member meeting $K$. It contains $T_n$
for some $n$, leaving only points of $K$ in the first $n$ rows
to be covered. There are only finitely many such points. Choosing
one member for each gives a finite subcover together with the
first member. $\blacksquare$
