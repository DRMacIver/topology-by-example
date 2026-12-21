---
value: true
status: lean
lean: TopologyByExample.NegativeChain.alpha
---
## Proof

Suppose the countably infinite sets $S_n$ converge to $x$.
If $x\in T$, choose a decreasing countable base $(V_n)$ of open
rays at $x$, allowing repetitions. Then $\bigcup_n(S_n\cap V_n)$
contains infinitely many points of every $S_n$. Outside $V_k$
only the first $k$ terms can contribute points, each contributing
finitely many.

Suppose $x\in L$. If infinitely many $S_n$ have infinite intersection
with $T$, the union of their traces on $T$ is countably infinite
and converges to $x$, since every neighbourhood of $x$ contains
$T$. Otherwise a tail of the sequence has infinite traces on $L$.
These traces converge to $x$ in $L$. By
[$\alpha_1$ in $L$](../negative-split/alpha-1.md), a countably
infinite subset of their union converges to $x$ and contains all but
finitely many points of each of them. It therefore meets infinitely
many $S_n$ in infinite sets. $\blacksquare$
