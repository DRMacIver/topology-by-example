---
value: true
status: lean
lean: TopologyByExample.CofiniteRealChain.locallyInjectivelyPathConnectedSpace
---
## Proof

Let $x \in X$ and let $U \subseteq X$ be an open neighbourhood of $x$.

*Case $x = \ell_{n, r} \in I_n$.* Set $V = U \cap I_n$. Then $V$ is open in $X$, contains $x$, and omits only a finite subset $F \subseteq I_n$. Given any two distinct points $a, b \in V$, choose $c \in \mathbb{R}$ larger than the real coordinates of $a, b$ and all points of $F$. Then $\gamma(0) = a$, $\gamma(1) = b$, and $\gamma(t) = \ell_{n, c + t}$ for $t \in (0, 1)$ is an injective continuous path from $a$ to $b$ in $V$.

*Case $x = g_n$.* Set $V = U \cap S_n$, where $S_n = \{g_n\} \cup I_{n-1} \cup I_n$. Then $V$ is open in $X$ and omits only finitely many points from $I_{n-1}$ and from $I_n$. Any two distinct points of $V$ lying in $I_{n-1} \cup \{g_n\}$, or both lying in $I_n \cup \{g_n\}$, are joined by an injective continuous path in $V$ as above. If $a \in V \cap I_{n-1}$ and $b \in V \cap I_n$, concatenating an injective path from $a$ to $g_n$ in $(V \cap I_{n-1}) \cup \{g_n\}$ with an injective path from $g_n$ to $b$ in $(V \cap I_n) \cup \{g_n\}$ gives an injective continuous path from $a$ to $b$ in $V$.

Thus every open neighbourhood of $x$ contains an open injectively path connected neighbourhood of $x$, so $X$ is locally injectively path connected. $\blacksquare$
