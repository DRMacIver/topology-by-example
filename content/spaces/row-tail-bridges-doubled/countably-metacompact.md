---
value: true
status: lean
lean: instance
---
Give the members of a countable open cover distinct natural numbers.
Assign each row to a member containing its pair $V_r$ and each
$D_{r,t}$ to a member containing that pair. Covering one point
of $V_r$ covers the whole row, and covering one point of $D_{r,t}$
covers both.

In member $i$ keep all assigned points and any $s_{r,n}$ belonging
to it with $n\ge i$. The new sets cover by assignment. A retained
point in $V_r$ keeps its whole row. A retained point in $D_{r,t}$
keeps a neighbourhood $B_{r,t,k}$ by taking $k\ge i$ sufficiently
large. This gives open sets. Each nonisolated point belongs only
to its assigned set and each $s_{r,n}$ only to its assigned set
and possibly sets with index at most $n$. Thus the refinement is
point finite. $\blacksquare$
