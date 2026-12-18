---
value: true
status: lean
lean: TopologyByExample.ThomasPlank.dimAtMostOne
---
Let $(U_i)_{i<m}$ be a finite open cover. On each row, choose an index $i$ whose
set contains the right endpoint. Assign the whole intersection of $U_i$ with
the row to $i$, then assign each remaining point to one index whose set
contains it. This partitions the row into open sets, since the remaining
points are isolated. The rows are open and pairwise disjoint, so the points
assigned to $i$ across the rows form pairwise disjoint open sets $R_i\subseteq U_i$.

Repeat the construction on the columns, using their top endpoints, to obtain
pairwise disjoint open sets $C_i\subseteq U_i$. Every point lies on a row or
a column, so $(R_i\cup C_i)_{i<m}$ is an open shrinking. Each point lies in
at most one $R_i$ and at most one $C_i$, giving multiplicity at most two.
$\blacksquare$
