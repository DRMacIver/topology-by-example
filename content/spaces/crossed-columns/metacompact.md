---
value: true
status: lean
lean: TopologyByExample.CrossedColumns.metacompact
---
For each label $p$, let $D(p)$ consist of the column at $p$ and
all its descendant columns. It is upper and contains the entire
column of every top it contains, so is [Scott-open](scott.md).

Given an open cover, take a member containing the bottom of each
column $p$ and intersect it with $D(p)$. The resulting open set
still covers the entire column, since open sets are upper. A point
in column $q$ belongs only to sets indexed by subexpressions of $q$,
of which there are finitely many. $\blacksquare$
