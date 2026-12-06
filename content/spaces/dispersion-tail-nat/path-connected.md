---
value: false
status: lean
lean: TopologyByExample.DispersionTailNat.not_pathPreconnectedSpace
---
## Proof

Suppose for contradiction that $\gamma : [0, 1] \to X$ is a continuous path from $(0, 0)$ to $\ell(0)$, and set $K = \gamma^{-1}(p)$. Because $\{p\}$ is closed in $X$, the set $K$ is closed in $[0, 1]$, and $0, 1 \notin K$. Every connected component of $[0, 1] \setminus K$ maps continuously into $X \setminus \{p\}$, which is totally disconnected, so $\gamma$ is constant on every connected component of $[0, 1] \setminus K$.

Let $I_0$ and $I_1$ be the connected components of $0$ and $1$ in $[0, 1] \setminus K$. Since $\gamma(0) = (0, 0) \ne \ell(0) = \gamma(1)$, the components $I_0$ and $I_1$ are disjoint, so $K$ is nonempty. Put $t_1 = \sup K \in K$. Because $1 \notin K$, we have $t_1 < 1$, and $(t_1, 1] \subseteq I_1$, whence $\gamma(t) = \ell(0)$ for all $t \in (t_1, 1]$. On the other hand, $U = X \setminus \{\ell(n) : n \in \mathbb{N}\}$ is an open neighbourhood of $p = \gamma(t_1)$, so by continuity $\gamma(t) \in U$ for $t > t_1$ sufficiently close to $t_1$, contradicting $\gamma(t) = \ell(0) \notin U$. Therefore $X$ is not path connected. $\blacksquare$
