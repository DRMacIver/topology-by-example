---
value: true
status: lean
lean: instance
---
Index a countable open cover by a subset $I$ of $\mathbb N$.
For each column choose a member $U_i$ containing $c(q,0)$, hence
the entire column. For each pair of bridge points also choose a
member $U_i$ containing both points. Give all points of each column
or pair the index chosen for it.

From $U_i$ retain all its points assigned index $i$ and all its
grid points $d(q,n)$ with $n\ge i$. The resulting sets still cover.
They are open at the column points since any retained column point
brings its whole column. At a retained bridge point choose $k$
with $B(s,t,k)\subseteq U_i$. The retained set then contains
$B(s,t,\max\{k,i\})$.

Each added point occurs only at its assigned index. A grid point
$d(q,n)$ occurs only at the index assigned to $C_q$ and possibly
at indices at most $n$. This open refinement is point finite.
$\blacksquare$
