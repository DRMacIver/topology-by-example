---
value: false
status: lean
lean: TopologyByExample.ColumnLimitGrid.not_firstCountableTopology_onePoint
---
Suppose $(U_i)_{i\in\mathbb N}$ is a countable open neighbourhood base
at infinity. For each column $m$, choose a point $d_m\in C_m$ lying
in every $U_i$ with $i\le m$ and $z_m\in U_i$. There are only finitely
many such conditions, and each excludes only finitely many points of
the column.

The complement of each $U_i$ is compact in $X$ and therefore contains
[only finitely many column limits](../column-limit-grid/compact.md).
Thus $U_i$ contains $d_m$ for all sufficiently large $m$.

Put $D=\{d_m:m\in\mathbb N\}$. The set $D\cup\{c\}$ is compact in $X$,
since every neighbourhood of $c$ contains all but finitely many points
of $D$. It is closed in $X$ since it meets each column in only one point.
Its complement in $X^*$ is therefore an open neighbourhood of infinity
containing no $U_i$, a contradiction. $\blacksquare$
