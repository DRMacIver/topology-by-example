---
value: false
status: lean
lean: TopologyByExample.PuncturedColumns.not_starCompact
---
Write $C_n=\{e_n\}\cup(\{n\}\times\mathbb N)$. Take the columns
$C_n$ and all $U_A$ with $A\notin p$. These sets form an open
cover, since for any $q\ne p$ there exists $A\in q$ with $A\notin p$.

Each member meets only columns whose indices form a set outside $p$.
This holds for a column itself because $p$ is free. It persists for
finite unions because $p$ is an ultrafilter. Thus the union of any
finite selection misses some $C_n$. Only $C_n$ contains $e_n$, so
the star of the union misses $e_n$. $\blacksquare$
