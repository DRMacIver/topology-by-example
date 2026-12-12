---
value: false
status: lean
lean: TopologyByExample.ColumnLimitGrid.not_coreCompactSpace_onePoint
---
Take the open set $U=X^*\setminus\{c\}$ and an arbitrary open neighbourhood
$V\subseteq U$ of infinity. We show that $V$ is not
[way below](../../properties/core-compact.md) $U$.

The compact set $X\setminus V$ contains
[only finitely many column limits](../column-limit-grid/compact.md).
For each $n$ with $z_n\in V$, choose one point $d_n\in C_n\cap V$,
possible since $V$ contains almost all of that column. Let $D$ be the
infinite set of chosen points.

The set $D\cup\{c\}$ is compact in $X$, since every neighbourhood of $c$
contains all but finitely many points of $D$. It is also closed in $X$,
since $D$ meets each column at most once. Thus $X^*\setminus(D\cup\{c\})$
is open. Together with the open singletons of $D$ it covers $U$, but no
finite subfamily covers $V$, which contains all of $D$. $\blacksquare$
