---
value: true
status: lean
lean: TopologyByExample.CofiniteWithDiscreteTail.injectivelyPathConnectedSpace
---
We show more generally that every open subset $U \subseteq X$ is injectively path connected in its subspace topology; taking $U = X$ gives that $X$ is injectively path connected.

Let $U \subseteq X$ be open and let $x, y \in U$ be distinct points. Since $U$ is nonempty and open, the set $G = (\mathbb{R} \setminus (U \cap \mathbb{R})) \cup (\{x, y\} \cap \mathbb{R})$ is a finite subset of $\mathbb{R}$, so $\mathbb{R} \setminus G$ has cardinality $\mathfrak{c} = |I|$. Choose an injection $e : I \to \mathbb{R} \setminus G$ and define $\gamma : I \to U$ by
$$\gamma(0) = x, \qquad \gamma(1) = y, \qquad \gamma(t) = e(t) \text{ for } t \in (0, 1).$$
Because $e(t) \in (U \cap \mathbb{R}) \setminus \{x, y\}$ for every $t \in (0, 1)$, the map $\gamma$ takes values in $U$ and is injective.

To see that $\gamma$ is continuous into $X$ (and hence into the subspace $U$), let $F \subseteq X$ be closed. If $F = X$, then $\gamma^{-1}(F) = I$ is closed. Otherwise $F \cap \mathbb{R}$ is finite. Every $t \in \gamma^{-1}(F) \setminus \{0, 1\}$ satisfies $\gamma(t) \in F \cap \mathbb{R}$, so
$$\gamma^{-1}(F) \subseteq \{0, 1\} \cup \gamma^{-1}(F \cap \mathbb{R}).$$
Because $\gamma$ is injective and $F \cap \mathbb{R}$ is finite, the set $\gamma^{-1}(F)$ is finite and hence closed in $I$. Therefore $\gamma$ is an injective continuous path in $U$ from $x$ to $y$, so $U$ is injectively path connected. $\blacksquare$
