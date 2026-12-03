---
name: Countability of spaces of continuous maps
kind: general
status: lean
lean: TopologyByExample.continuousMap_secondCountable_separable
concerns:
  properties: [second-countable, separable, locally-compact]
---
## Statement

Let $X$ be [locally compact](../properties/locally-compact.md) and [second countable](../properties/second-countable.md), and let $Y$ be second countable. Then $C(X, Y)$, the space of continuous functions from $X$ to $Y$ with the compact-open topology, is second countable and [separable](../properties/separable.md).

## Proof

Fix countable bases $\mathcal{U}$ for $X$ and $\mathcal{V}$ for $Y$. For each pair $(U_1, U_2) \in \mathcal{U} \times \mathcal{U}$ for which there exists a compact subset $K \subseteq X$ with $U_1 \subseteq K \subseteq U_2$, choose one such compact set $K_{U_1, U_2}$, and let $\mathcal{K}$ be the resulting countable family of compact subsets of $X$. Whenever $x \in W$ with $W \subseteq X$ open, pick $U_2 \in \mathcal{U}$ with $x \in U_2 \subseteq W$; by local compactness, $U_2$ contains a compact neighbourhood $K'$ of $x$, so there is $U_1 \in \mathcal{U}$ with $x \in U_1 \subseteq K' \subseteq U_2$. Then $K_{U_1, U_2} \in \mathcal{K}$ satisfies $x \in U_1 \subseteq K_{U_1, U_2} \subseteq U_2 \subseteq W$, so $K_{U_1, U_2}$ is a compact neighbourhood of $x$ contained in $W$.

Let $\mathcal{V}_{\mathrm{fin}}$ be the countable collection of all finite unions of members of $\mathcal{V}$. For $K \in \mathcal{K}$ and $V \in \mathcal{V}_{\mathrm{fin}}$, let
$$[K, V] = \{f \in C(X, Y) : f(K) \subseteq V\}.$$
Each $[K, V]$ is open in the compact-open topology, and the family $\mathcal{S} = \{[K, V] : K \in \mathcal{K},\, V \in \mathcal{V}_{\mathrm{fin}}\}$ is countable.

We show that $\mathcal{S}$ is a subbase for the compact-open topology. Given any compact $L \subseteq X$, open $O \subseteq Y$, and $f \in [L, O]$, the compact set $f(L) \subseteq O$ is covered by finitely many members of $\mathcal{V}$ contained in $O$; let $V \in \mathcal{V}_{\mathrm{fin}}$ be their union, so $f(L) \subseteq V \subseteq O$. Each $x \in L$ lies in the open set $f^{-1}(V)$, so by the property of $\mathcal{K}$ there is $K_x \in \mathcal{K}$ that is a neighbourhood of $x$ and satisfies $K_x \subseteq f^{-1}(V)$. Since the interiors of the sets $K_x$ cover the compact set $L$, finitely many of them, say $K_1, \dots, K_n \in \mathcal{K}$, cover $L$. Then $f \in \bigcap_{i=1}^n [K_i, V] \subseteq [L, O]$, because any $g$ mapping every $K_i$ into $V$ maps $L \subseteq \bigcup_{i=1}^n K_i$ into $V \subseteq O$.

Finite intersections of members of the countable subbase $\mathcal{S}$ form a countable base for $C(X, Y)$, so $C(X, Y)$ is second countable. Choosing one point from each nonempty member of this countable base gives a countable dense subset, so $C(X, Y)$ is also separable. $\blacksquare$
