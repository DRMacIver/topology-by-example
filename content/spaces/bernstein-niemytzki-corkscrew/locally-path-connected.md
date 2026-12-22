---
value: true
status: lean
lean: TopologyByExample.BernsteinNiemytzkiCorkscrew.locallyPathConnectedSpace
---
We show that every point $x \in X$ has a neighbourhood base of path-connected sets.

*At the upper end $a^+$.* Let $U$ be an open neighbourhood of $a^+$. Choose $M \in \mathbb{Z}$ such that $q_n(N) \subseteq U$ for all $n \ge M$, and set $T_M = \{a^+\} \cup \bigcup_{n \ge M} q_n(N) \subseteq U$. The set
$$V = \{a^+\} \cup \bigcup_{n > M + 1} q_n(N) \cup q_{M+1}(N \setminus E)$$
is an open neighbourhood of $a^+$ contained in $T_M$, where $E = K$ if $M + 1$ is even and $E = H$ if $M + 1$ is odd: its preimage under $q_k$ is $N$ for $k > M + 1$, the open set $N \setminus E$ for $k = M + 1$, and $\emptyset$ for $k \le M$. Thus $T_M$ is a neighbourhood of $a^+$.

To show that $T_M$ is path connected, pick $h_0 \in H$ and $k_0 \in K$. Because $N$ is [path connected](../niemytzki-plane/path-connected.md), choose a path $\alpha : I \to N$ from $h_0$ to $k_0$. Define a path $\gamma : I \to T_M$ ending at $\gamma(1) = a^+$ as follows: for $t \in [0, 1)$, let $s = t / (1 - t) \in [0, \infty)$, let $j = \lfloor s \rfloor$ and $r = s - j \in [0, 1)$, and set
$$\gamma(t) = \begin{cases} q_{M+j}(\alpha(1 - r)) & \text{if } M + j \text{ is even,} \\ q_{M+j}(\alpha(r)) & \text{if } M + j \text{ is odd.} \end{cases}$$
At each integer transition $s = j + 1$, the left and right limits coincide because $q_{M+j}(h_0) = q_{M+j+1}(h_0)$ when $M + j$ is even and $q_{M+j}(k_0) = q_{M+j+1}(k_0)$ when $M + j$ is odd; as $t \to 1^-$, $M + j \to +\infty$, so $\gamma(t)$ enters every neighbourhood of $a^+$. Hence $\gamma$ is continuous. Any point $q_n(y) \in T_M$ with $n \ge M$ joins within $q_n(N)$ to the start point of the $(n - M)$-th segment of $\gamma$ and then along $\gamma$ to $a^+$. Thus $T_M$ is path connected.

*At the lower end $a^-$.* Replacing $n \ge M$ by $n \le M$ and $M + j$ by $M - j$ (using $\alpha$ on even levels and $\alpha(1 - \cdot)$ on odd levels) gives a path-connected neighbourhood $L_M = \{a^-\} \cup \bigcup_{n \le M} q_n(N) \subseteq U$ of $a^-$.

*At an ordinary point $x = q_n(y)$.* The Niemytzki plane $N$ is [locally injectively path connected](../niemytzki-plane/locally-injectively-path-connected.md) and hence [locally path connected](../../theorems/locally-injectively-path-connected-implies-locally-path-connected.md). Let $U$ be an open neighbourhood of $x$ in $X$.
- If $y \notin H \cup K$, let $W = q_n^{-1}(U) \setminus (H \cup K)$, an open neighbourhood of $y$ in $N$. Pick a path-connected neighbourhood $V \subseteq W$ of $y$ in $N$. Because $V$ is disjoint from $H \cup K$, $q_n(\operatorname{int} V)$ is open in $X$, so $q_n(V)$ is a path-connected neighbourhood of $x$ contained in $U$.
- If $y \in H$, choose the even integer $m$ with $q_n(y) = q_m(y) = q_{m+1}(y)$, and let $W = q_m^{-1}(U) \cap q_{m+1}^{-1}(U) \setminus K$. Pick a path-connected neighbourhood $V \subseteq W$ of $y$ in $N$. Because $\operatorname{int} V$ is disjoint from $K$, the set $q_m(\operatorname{int} V) \cup q_{m+1}(\operatorname{int} V)$ is open in $X$ (its preimage under $q_k$ is $\operatorname{int} V$ for $k \in \{m, m + 1\}$ and $\emptyset$ otherwise). Hence $q_m(V) \cup q_{m+1}(V)$ is a neighbourhood of $x$ contained in $U$; as the union of two path-connected sets meeting at $x$, it is path connected.
- If $y \in K$, the same argument with the odd integer $m$ satisfying $q_n(y) = q_m(y) = q_{m+1}(y)$ and $W = q_m^{-1}(U) \cap q_{m+1}^{-1}(U) \setminus H$ produces a path-connected neighbourhood $q_m(V) \cup q_{m+1}(V) \subseteq U$ of $x$.

Thus $X$ is locally path connected. $\blacksquare$
