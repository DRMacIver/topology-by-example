---
value: true
status: lean
lean: instance
---
Index a countable open cover by $I\subseteq\mathbb N$. Assign $a$
to one member containing it. Assign $C_{r,n}\cup\{s_{r,n}\}$
to one member containing $c^0_{r,n}$. Such a member contains the
whole triple.

In member $i$ retain all points assigned to it and all its isolated
points $s_{r,n}$ with $n\ge i$. The assignments ensure coverage.
At each retained nonisolated point choose a basic neighbourhood
in the original member with threshold at least $i$. Its points
are all retained, so the refinement is open. A nonisolated point
belongs only to its assigned set. Each $s_{r,n}$ belongs at most
to its assigned set and the sets with index at most $n$. Thus the
refinement is point finite. $\blacksquare$
