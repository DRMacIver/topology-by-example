---
name: Clopen separation from countable closed discrete covers
kind: general
concerns: {properties: [normal, zero-dimensional]}
status: lean
lean: TopologyByExample.exists_isClopen_separator_of_closed_discrete_cover
---
## Statement

Let $X$ be [normal](../properties/normal.md). Suppose $X=\bigcup_{n\in\mathbb N}D_n$
and every subset of each $D_n$ is closed in $X$. If $A,B\subseteq X$ are
disjoint closed sets, there is a clopen set $U$ containing $A$ and disjoint from $B$.

## Proof

*Extending a separation.* Suppose $C,E$ are disjoint closed sets. The sets
$C\cup(D_n\setminus E)$ and $E$ are closed and disjoint. By normality, choose
open neighbourhoods $G,H$ of these sets with disjoint closures: first separate
the closed sets by disjoint open sets, then shrink each neighbourhood so that
its closure lies in the corresponding open set. The closed sets
$C'=\overline G$ and $E'=\overline H$ are disjoint, their interiors contain
$C$ and $E$ respectively, and their interiors together contain $D_n$.

*Taking unions.* Starting with $C_0=A$ and $E_0=B$, apply this construction at
step $n$ to obtain $C_{n+1},E_{n+1}$. Put
$$U=\bigcup_n\operatorname{int}C_n,\qquad V=\bigcup_n\operatorname{int}E_n.$$
Both sets are open. They are disjoint, since a point in both would belong to
$C_k\cap E_k$ for a sufficiently large common index $k$.
They cover $X$, since their union contains each $D_n$. Thus $U=X\setminus V$
is also closed. Finally $A\subseteq\operatorname{int}C_1\subseteq U$ and
$B\subseteq\operatorname{int}E_1\subseteq V$. $\blacksquare$
