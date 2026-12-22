---
value: true
status: lean
lean: TopologyByExample.LineCodedCylinder.coreCompactSpace
---
The space $S$ is core-compact, since [the cofinite-point extension preserves
core-compactness](../../theorems/cofinite-point-core-compact.md) and [the coded cylinder space is
core-compact](../coded-cylinder-space/core-compact.md).

Let $U\subseteq X$ be open and $x\in U$. The set $U\cap S$ is open in $S$. If $x\in S$, choose an open subset $O$ of $S$
with $x\in O$ and $O\ll U\cap S$ in $S$. If $x\notin S$, let $O=\varnothing$. Put
$$
V=(U\cap J)\cup O.
$$
Then $x\in V\subseteq U$. The complement of $V$ is $(X\setminus U)\cup(S\setminus O)$. The set $S\setminus O$ is closed in
$S$ and hence in $X$. So $V$ is open.

Let $\mathcal U$ be an open cover of $U$. The traces of its members on $S$ cover $U\cap S$, so finitely many members
of $\mathcal U$ cover $O$. The set $U\cap J$ is compact, because every subset of $J$ is compact. So finitely many
members of $\mathcal U$ cover $U\cap J$. Together they cover $V$, and $V\ll U$. $\blacksquare$
