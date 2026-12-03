---
value: false
status: lean
lean: TopologyByExample.BingExampleH.not_firstCountableTopology
---
## Proof

Suppose $x_0$ had a countable neighbourhood base $\{U_k : k \in \mathbb{N}\}$. Each $U_k$ contains a spike $N(0, F_k, n_k)$ for some finite $F_k \subseteq Q$ and $n_k \in \mathbb{N}$. The union $\bigcup_{k \in \mathbb{N}} F_k$ is countable, whereas uncountably many subsets $q \subseteq \mathbb{R}$ contain $0$; choose such a $q \notin \bigcup_{k \in \mathbb{N}} F_k$.

Because $x_0(q) = 1$, the set $V = \{y \in X : y(q) \equiv 1 \pmod{2}\}$ contains $N(0, \{q\}, 0)$ and is therefore a neighbourhood of $x_0$. Yet for each $k \in \mathbb{N}$, the function $y_k \in X$ defined by $y_k(r) = 2(n_k + 2) + x_0(r)$ for $r \in F_k$ and $y_k(r) = 2(n_k + 2)$ for $r \notin F_k$ lies in $N(0, F_k, n_k) \subseteq U_k$, while $y_k(q) = 2(n_k + 2)$ is even, so $y_k \notin V$. Hence no $U_k$ is contained in $V$, a contradiction. $\blacksquare$
