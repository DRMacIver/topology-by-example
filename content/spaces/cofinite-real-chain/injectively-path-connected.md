---
value: true
status: lean
lean: TopologyByExample.CofiniteRealChain.injectivelyPathConnectedSpace
---
## Proof

Let $x, y \in X$ be distinct. Any injection $\gamma : [0, 1] \to X$ that takes values inside a single link $L_n$ is continuous, because the preimage of a set missing only finitely many points of $L_n$ is cofinite in $[0, 1]$ and hence open in $[0, 1]$.

*Case 1: $x$ and $y$ lie in a common link $L_n$.* Choose a shift $c \in \mathbb{R}$ such that the open interval $(c, c + 1)$ avoids the real coordinates of $x$ and $y$ (if either lies in $I_n$). Defining $\gamma(0) = x$, $\gamma(1) = y$, and $\gamma(t) = \ell_{n, c + t}$ for $t \in (0, 1)$ gives an injective continuous path from $x$ to $y$ in $L_n$.

*Case 2: $x$ and $y$ lie in distinct links.* Reversing the path if needed, assume $x \in L_m$ and $y \in L_k$ with $m < k$. Partition $[0, 1]$ into $k - m + 1$ subintervals using the gluing points $g_{m+1}, g_{m+2}, \dots, g_k$ as intermediate endpoints, and traverse each link $L_j$ ($m \le j \le k$) on its subinterval by an injective continuous map landing in $I_j$ on the interior of the subinterval (avoiding $x$ and $y$). Because the interiors $I_j$ for distinct $j$ are pairwise disjoint and the gluing points $g_{m+1}, \dots, g_k$ are distinct, the concatenated map $\gamma : [0, 1] \to X$ is continuous and injective from $x$ to $y$. Therefore $X$ is injectively path connected. $\blacksquare$
