---
value: false
status: lean
lean: TopologyByExample.LinkedGridRows.not_pointwiseCountableType
---
Suppose $K$ is compact, contains $p_0$ and has a countable base of
open neighbourhoods $(U_m)_{m\in\mathbb N}$, allowing repetitions.
We show that $p_n\in K$ forces $p_{n+1}\in K$.

Suppose $p_n\in K$ but $p_{n+1}\notin K$. Then $K\cap D_{n+1}$
is finite by the [compactness criterion](results/compact-subsets.md).
For each $m$ the set
$$
A_m=\{r\in G:d_{n+1,r}\notin U_m\}
    \cup\{r\in G:d_{n+1,r}\in K\}
$$
is small, since $p_n\in U_m$. Choose $i_m\ge m$ such that column
$i_m$ meets $A_m$ in only finitely many points. Choose $j_m$ with
$r_m=(i_m,j_m)\notin A_m$.

The set of selected indices is small. In column $i$ only indices
chosen at steps $m\le i$ can occur. Thus the complement of
$$
\{p_{n+1}\}\cup\{d_{n+1,r_m}:m\in\mathbb N\}
$$
is open. It contains $K$ but omits a point of every $U_m$,
contradicting the base property.

It follows that $K$ contains every pole, contradicting the fact
that it meets only finitely many rows. $\blacksquare$

Consequently the space also [fails countable type](../../theorems/countable-type-implies-pointwise-countable-type.md).
