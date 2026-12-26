---
name: Inseparability of opposite tails
order: 2
status: lean
lean: TopologyByExample.TwoSidedGap.Data.not_disjoint_tails
---
## Statement

Suppose $U,V$ are open in $X$. If $e_0(\alpha)\in U$ for every $\alpha>i$
and $e_1(\alpha)\in V$ for every $\alpha>j$, then $U\cap V\ne\varnothing$.

## Proof

First, $A_\alpha\cap B_\beta$ is finite for any $\alpha,\beta$. At the
larger index the two layers are disjoint, and each original layer differs
from a subset of its later layer by only finitely many points.

For every $\alpha$ we have $A_\alpha\setminus A_i\subseteq^* U\cap\mathbb N$.
Use transfinite induction. For $\alpha\leq i$ the difference is finite. For
$\alpha>i$ take a block in $U$ at $e_0(\alpha)$ with lower endpoint $\beta$.
All but finitely many elements of $A_\alpha\setminus A_\beta$ lie in $U$,
and the induction hypothesis handles $A_\beta\setminus A_i$. Similarly
$B_\alpha\setminus B_j\subseteq^* V\cap\mathbb N$.

If the open sets were disjoint, put
$$
L=(A_i\cup(U\cap\mathbb N))\setminus B_j.
$$
We would have $A_\alpha\subseteq^* L$, since removing $B_j$ costs only
finitely many points of $A_\alpha$. Since $U$ misses $V$,
$$
L\cap B_\alpha\subseteq
(A_i\cap B_\alpha)\cup\bigl((B_\alpha\setminus B_j)\setminus V\bigr).
$$
The first set is finite by the intersection argument above and the second
by the induction on the right side. Thus $L\cap B_\alpha$ is finite.
This contradicts the gap condition. $\blacksquare$
