---
value: true
status: lean
lean: instance
---
Let $(U_i)_{i\in I}$ be a countable open cover with $I\subseteq\mathbb N$.
Assign each row $R_r$ to one member containing $v_r$ and hence
containing the row. Assign each $b_{r,t}$ to one member containing it.

In $U_i$ keep the points assigned to it and all its points $s_{r,n}$
with $n\ge i$. Each retained $v_r$ keeps its row. Each retained
$b_{r,t}$ keeps a neighbourhood $B_{r,t,k}$ by choosing $k\ge i$
large enough that $B_{r,t,k}\subseteq U_i$. Thus the new sets are
open and cover by assignment. A nonisolated point belongs only to
its assigned set. A point $s_{r,n}$ belongs only to the set assigned
to its row and possibly those numbered at most $n$. This gives
a point-finite refinement. $\blacksquare$
