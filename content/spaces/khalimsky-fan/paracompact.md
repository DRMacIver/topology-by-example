---
value: true
status: lean
lean: TopologyByExample.KhalimskyFan.paracompact
---
Given an open cover, keep one member $U$ containing $\infty$. For each $i$ choose $N_i$ such that $(i,n)\in U$ whenever $n\ge N_i$. Add the least open neighbourhood of each $(i,n)$ with $n<N_i$. Each such neighbourhood lies in any cover member containing its centre, so this is an open refinement covering the fan.

Each ray is open and meets only $U$ and the finitely many neighbourhoods added on that ray. The basic neighbourhood $B(f)$ with $f(i)=N_i+1$ meets none of the added sets, since their indices on ray $i$ are at most $N_i$. Thus the refinement is locally finite. $\blacksquare$
