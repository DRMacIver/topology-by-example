---
value: true
status: lean
lean: TopologyByExample.SignedRanks.strict
---
Suppose $x\in\overline{S_n}$ for every $n\in\mathbb N$.
Having chosen $y_i\in S_i$ for $i<n$, put
$$
E_n=\left(\bigcup_{i<n}P(y_i)\right)\setminus P(x)
$$
and choose $y_n\in S_n\cap U(x,n,E_n)$. The set $E_n$ is finite
and misses $P(x)$, so this choice is possible.

Every positive label outside $P(x)$ occurs in at most one of
the $y_n$. Hence for each basic neighbourhood $U(x,m,E)$ the
finite set $E$ misses $P(y_n)$ eventually. Once $n\ge m$ we also
have $y_n\in C_m(x)$, so $y_n\to x$. $\blacksquare$
