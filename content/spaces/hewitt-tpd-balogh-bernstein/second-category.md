---
value: false
status: lean
lean: TopologyByExample.Balogh.HewittBernstein.isMeagre
lean_proof: "fun h ↦ h TopologyByExample.Balogh.HewittBernstein.isMeagre"
---
For $n\in\mathbb Z$ let $X_n=\bigcup_{i\in I}c_i(q_n(L))$, where $q_n:L\to T$ is the inclusion of the $n$-th copy of $L$. The space $X$ is the union of $\iota(B)$ and the sets $X_n$. We show that these sets are closed and have empty interior.

The set $\iota(B)$ is [closed](countably-metacompact.md). The set $X_n$ does not meet $\iota(B)$. For each $j\in I$ the set $c_j^{-1}(X_n)$ is the union of $q_n(L)$ and some of the two ends of $T$. The set $q_n(L)$ is closed in $T$, since its preimage meets the $n$-th copy of $L$ in the whole copy, the two adjacent copies in the closed sets $H$ and $K$, and no other copy. So $X_n$ is closed.

Let $x\in X$, and let $U$ be an open neighbourhood of $x$. There is an index $i\in I$ with $\Gamma(i)=(x,x)$. Then $c_i(a^+)=x$, so $c_i^{-1}(U)$ is a neighbourhood of $a^+$. Hence it contains $q_m(L)$ for all sufficiently large $m$. So $U$ contains points outside $\iota(B)$. The levels $q_m(L)$ and $q_n(L)$ are disjoint for $m\ge n+2$, since only consecutive levels of $T$ are glued. So $U$ also contains points outside $X_n$. Hence neither $\iota(B)$ nor $X_n$ contains a nonempty open set, and $X$ is meagre. $\blacksquare$
