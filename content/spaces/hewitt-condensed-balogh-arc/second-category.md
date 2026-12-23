---
value: false
status: lean
lean: TopologyByExample.Balogh.HewittArcs.isMeagre
lean_proof: "fun h ↦ h TopologyByExample.Balogh.HewittArcs.isMeagre"
---
For $n\in\mathbb Z$ let $X_n=\bigcup_{i\in \Lambda}c_i(q_n(N))$, where $q_n:N\to T$ is the inclusion of the $n$-th copy of $N$. The space $X$ is the union of $\iota(B)$ and the sets $X_n$. We show that these sets are closed and have empty interior.

The set $\iota(B)$ is [closed](countably-metacompact.md). The set $X_n$ does not meet $\iota(B)$. For each $j\in \Lambda$ the set $c_j^{-1}(X_n)$ is the union of $q_n(N)$ and some of the two ends of $T$. The set $q_n(N)$ is closed in $T$, since its preimage meets the $n$-th copy of $N$ in the whole copy, the two adjacent copies in the closed sets $H$ and $K$, and no other copy. So $X_n$ is closed.

Let $x\in X$, and let $U$ be an open neighbourhood of $x$. There is an index $i\in \Lambda$ with $\Gamma(i)=(x,x)$. Then $c_i(a^+)=x$, so $c_i^{-1}(U)$ is a neighbourhood of $a^+$. Hence it contains $q_m(N)$ for all sufficiently large $m$. So $U$ contains points outside $\iota(B)$. The levels $q_m(N)$ and $q_n(N)$ are disjoint for $m\ge n+2$, since only consecutive levels of $T$ are glued. So $U$ also contains points outside $X_n$. Hence neither $\iota(B)$ nor $X_n$ contains a nonempty open set, and $X$ is meagre. $\blacksquare$
