---
value: true
status: lean
lean: instance
---
Let $\mathcal U$ be an open cover. For each $b\in B$, take the shortest
initial segment of $b$ whose cylinder lies in a member of $\mathcal U$.
These cylinders partition $B$, since any two intersecting cylinders
are nested. Give the distinct cylinders distinct natural numbers $n$
and choose $U_n\in\mathcal U$ containing the cylinder $C_n$.

Replace each $C_n$ by
$$
V_n=C_n\cup\{d\in D\cap U_n:d\ge n\}.
$$
This is open since $U_n$ contains all but finitely many points of $D$.
Each $b\in B$ belongs to just one $V_n$, and each $d\in D$ belongs
to at most $d+1$ of them. Add finitely many members of $\mathcal U$
to cover $D$, which is possible since any one nonempty member leaves
only finitely many points of $D$ uncovered. The resulting open
refinement is point finite. $\blacksquare$
