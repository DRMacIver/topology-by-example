---
value: false
status: lean
lean: TopologyByExample.BernsteinCellFan.not_kRothberger
---
Partition the levels into infinite sets $I_0,I_1,\ldots$. For cover $r$
take the complements of the individual cells at levels in $I_r$.

To see that this is a $k$-cover, put a given compact set inside
[$T(m,F)$](strategically-k-menger.md). Take $n\in I_r$ with $n\ge m$
and $n+1>|F|$. The set $T(m,F)$ meets at most $|F|$ of the $n+1$ cells on
level $n$, so the complement of some cell contains the compact set.

Choosing one member per cover specifies an omitted cell $Z_{n_r,i_r}$
at each of distinct levels $n_r$. Choose $g\in G$ with $g(n_r)=i_r$
for every $r$. The compact column $C_g$ meets every omitted cell, so
none of the chosen members contains it. $\blacksquare$
