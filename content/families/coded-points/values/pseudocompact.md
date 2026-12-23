---
property: pseudocompact
value: true
status: lean
lean: TopologyByExample.CodedPoints.pseudocompactSpace
---
Let $f:T\to\mathbb R$ be continuous and unbounded. We regard $T$ as a dense subspace of $[0,1]^{\Gamma}$. The sets $U_n=\{t:|f(t)|>n\}$ are open and nonempty. By compactness there is a $z\in[0,1]^{\Gamma}$ that is in the closure of every $U_n$. Let $U_n=T\cap W_n$ with $W_n$ open in the power. Membership in $\overline{W_n}$ depends only on [countably many coordinates](../../../theorems/power-open-set-closures-countable-coordinates.md). So there is a countable set $J\subseteq\Gamma$ such that all functions that agree with $z$ on $J$ are in $\overline{W_n}$ for every $n$. All heights are at most $1$. So by the first fact in the [description of the space](../index.md) there is a point $t$ of level $1$ that agrees with $z$ on $J$. As $T$ is dense, $\overline{W_n}\cap T$ is the closure of $U_n$ in $T$. So $|f(t)|\ge n$ for all $n$, a contradiction. $\blacksquare$
