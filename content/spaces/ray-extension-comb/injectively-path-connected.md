---
value: true
status: lean
lean: TopologyByExample.RayExtensionComb.injectivelyPathConnectedSpace
---
## Proof

Let $p, q \in Y$ be distinct points. We construct an injective continuous map $\gamma : I \to Y$ with $\gamma(0) = p$ and $\gamma(1) = q$.

*Both points in $\iota_1(X)$.* Write $p = \iota_1(x)$ and $q = \iota_1(y)$ with $x \ne y$ in $X$. Because the comb space $X$ is [injectively path connected](../comb-space/injectively-path-connected.md), there is an injective continuous map $\alpha : I \to X$ with $\alpha(0) = x$ and $\alpha(1) = y$. Then $\iota_1 \circ \alpha : I \to Y$ is an injective continuous map joining $p$ to $q$.

*Both points in $\iota_2(\mathbb{R})$.* Write $p = \iota_2(r)$ and $q = \iota_2(s)$ with $r \ne s$. Define $\gamma : I \to Y$ by $\gamma(t) = \iota_2((1 - t)r + ts)$. This map is injective because $r \ne s$. For every $a \in \mathbb{R}$, the preimage $\gamma^{-1}(R_a) = \{t \in I : (1 - t)r + ts > a\}$ is open in $I$, while $\gamma^{-1}(\iota_1(U)) = \emptyset$ for every open $U \subseteq X$ and $\gamma^{-1}(Y) = I$. Hence $\gamma$ is continuous and joins $p$ to $q$.

*One point in $\iota_1(X)$ and one in $\iota_2(\mathbb{R})$.* Suppose $p = \iota_1(x)$ and $q = \iota_2(r)$. Because the comb space $X$ is [injectively path connected](../comb-space/injectively-path-connected.md) and has at least two points, pick $x' \in X \setminus \{x\}$ and an injective continuous map $\alpha : I \to X$ with $\alpha(0) = x$ and $\alpha(1) = x'$. Define $\gamma : I \to Y$ by
$$
\gamma(t) = \begin{cases}
\iota_1(\alpha(t)) & \text{if } t < 1, \\
\iota_2(r) & \text{if } t = 1.
\end{cases}
$$
This map is injective: $\alpha$ is injective on $[0, 1)$, and $\iota_1(X)$ is disjoint from $\iota_2(\mathbb{R})$. It satisfies $\gamma(0) = \iota_1(x) = p$ and $\gamma(1) = \iota_2(r) = q$. To check continuity, take any open set $W \subseteq Y$. If $W = \iota_1(U)$ for some open $U \subseteq X$, then $\gamma^{-1}(W) = \alpha^{-1}(U) \cap [0, 1)$, which is open in $I$. Otherwise $W = R_a$ for some $a \in \mathbb{R}$ or $W = Y$: if $\iota_2(r) \in W$, then $\iota_1(X) \subseteq W$ as well, so $\gamma^{-1}(W) = I$; if $\iota_2(r) \notin W$, then $\iota_1(X) \subseteq W$ still holds, so $\gamma^{-1}(W) = [0, 1)$, which is open in $I$. Thus $\gamma$ is continuous. If instead $p = \iota_2(r)$ and $q = \iota_1(x)$, reversing the parameter via $t \mapsto \gamma(1 - t)$ gives an injective continuous map from $p$ to $q$. $\blacksquare$
