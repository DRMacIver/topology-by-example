---
value: true
status: lean
lean: instance
---
## Proof

Let $H,K$ be separated sets. For $S\subseteq I$ and $n\in\mathbb N$ put $V_n(S)=\bigcup_{k\le n}d^{n-k}(S)\times\{k\}$. This is open by the defining filter test. Let $W_n(S)$ agree with the complement of $V_n(S)$ up to height $n$ and with the complement of $\overline{S\times\{n\}}$ above it. This is open too. Below height $n+1$ use the opposite side of each filter cut. At height $n+1$ an open neighbourhood avoiding $S\times\{n\}$ suffices, and above it use the open complement of the closure.

Write $H_n,K_n$ for the horizontal traces. An open neighbourhood of $H$ is
$$\bigcup_n\left(V_n(H_n)\cap\bigcap_{k\le n} W_k(K_k)\right).$$
Indeed, a point of $H$ at height $n$ belongs to the term with that index, since it lies outside $\overline K$. Interchanging $H$ and $K$ gives an open neighbourhood of $K$. Terms with indices $n,m$ from these two unions are disjoint, since the term of larger index avoids the positive cut in the term of smaller index, also when the indices agree. $\blacksquare$
