---
value: true
status: lean
lean: TopologyByExample.PeriodicDouble.finiteDimensional
---
Given a finite open cover $(U_i)_{i<m}$, choose $i(x)$ with $x\in U_{i(x)}$
for each point $x$. Put
$$
V_i=\bigcup_{i(x)=i}(U_i\cap N(x)).
$$
These sets form an open shrinking which covers $D$. If $y\in V_i$, then
$i=i(x)$ for some $x$ whose [level](index.md) differs from that of $y$ by at most
one. There are at most $3\cdot368$ such points $x$, so $y$ lies in at
most this many of the sets $V_i$. $\blacksquare$
