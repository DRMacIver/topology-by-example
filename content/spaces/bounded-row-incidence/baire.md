---
value: false
status: lean
lean: TopologyByExample.RowIncidence.Bounded.not_baire
lean_proof: TopologyByExample.RowIncidence.Bounded.not_baire false
---
Choose distinct labels $i_0,i_1,\ldots$ and put
$$
G_n=\bigcup_{k\ge n}\uparrow\{(i_k,k)\}.
$$
Each $G_n$ is open and contains $R_{i_n}$, so it is dense by
[hyperconnectedness](hyperconnected.md). No foot lies in $G_0$.
For a test $t$ choose $m$ with $H_m(t)$ finite. Only finitely many
$k\ge m$ can satisfy $(i_k,k)\in t$, since then $i_k\in H_m(t)$.
Thus $t$ misses $G_n$ for all sufficiently large $n$. The intersection
is empty, hence is not dense in this nonempty space. $\blacksquare$
