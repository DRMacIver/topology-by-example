---
name: The countable closed sum theorem for covering dimension
kind: general
status: lean
lean: TopologyByExample.PolishSpaces.coveringDimLe_of_iUnion_isClosed
concerns:
  properties: [normal, finite-dimensional]
---
## Statement

Let $X$ be [normal](../properties/normal.md) and let $X=\bigcup_{k\in\mathbb N}F_k$
where each $F_k$ is closed in $X$. If each $F_k$ has
[covering dimension](../properties/finite-dimensional.md) at most $d$
for the same $d\in\mathbb N$, then so does $X$.

## Proof

We shrink a finite open cover successively over the $F_k$ and then
enlarge the limiting closed cover without increasing its multiplicity.

*One shrinking step.* Given a finite open cover $(U_i)$ and a closed
$F=F_k$, choose an open cover $(V_i)$ with $\overline{V_i}\subseteq U_i$.
Indeed, replace each $U_i$ in turn by an open neighbourhood of the
closed set missed by the other current members, with closure in $U_i$.
Normality permits each replacement. On $F$ shrink the cover $(V_i\cap F)$
to an open cover $(O_i\cap F)$ of multiplicity at most $d+1$, with
each $O_i$ open in $X$. Then
$$
W_i=(O_i\cap V_i)\cup(V_i\setminus F)
$$
cover $X$, satisfy $\overline{W_i}\subseteq U_i$ and have multiplicity
at most $d+1$ on $F$.

*The limiting cover.* Start from any finite open cover $(U_i^0)$.
Apply the step at $F_k$ to $(U_i^k)$ to get $(U_i^{k+1})$. Put
$$
C_i=\bigcap_k U_i^k=\bigcap_k\overline{U_i^{k+1}}.
$$
These closed sets cover $X$. For each point, some index covers it at
arbitrarily late stages and hence at every stage. On $F_k$ the
multiplicity is at most that of $(U_i^{k+1})$, so it is at most $d+1$
everywhere.

*Returning to open sets.* Enlarge each $C_i$ in turn to a closed
neighbourhood inside $U_i^0$, keeping every empty intersection empty.
At each step consider all intersections of other current members which
miss the set being enlarged. Their union is closed and disjoint from
that set, so normality allows the enlargement to avoid the union.
Taking interiors now gives an open shrinking of the original cover
with multiplicity at most $d+1$. $\blacksquare$
