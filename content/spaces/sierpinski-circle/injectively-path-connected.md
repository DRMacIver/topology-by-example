---
value: true
status: lean
lean: TopologyByExample.SierpinskiCircle.injectivelyPathConnectedSpace
---
## Proof

Let $p, q \in X$ be distinct points. We construct an injective continuous map $\gamma : I \to X$ with $\gamma(0) = p$ and $\gamma(1) = q$.

*Both points in $\iota(S^1)$.* Write $p = \iota(z_1)$ and $q = \iota(z_2)$ with $z_1 \ne z_2$ in $S^1$. Because $S^1$ is [injectively path connected](../circle/injectively-path-connected.md), there is an injective continuous map $\alpha : I \to S^1$ with $\alpha(0) = z_1$ and $\alpha(1) = z_2$. Then $\iota \circ \alpha : I \to X$ is an injective continuous map joining $p$ to $q$.

*From $d$ to $\iota(-1)$.* Define $\gamma : I \to X$ by $\gamma(0) = d$ and $\gamma(t) = \iota(e^{i(\pi + 2\pi t)})$ for $t \in (0, 1]$. Then $\gamma(0) = d$ and $\gamma(1) = \iota(e^{3\pi i}) = \iota(-1)$, and $\gamma$ is injective because $t \mapsto e^{i(\pi + 2\pi t)}$ is injective on $(0, 1]$ and $d \notin \iota(S^1)$. Write $\alpha(t) = e^{i(\pi + 2\pi t)}$, which is continuous with $\alpha(0) = -1$. For any open set $W \subseteq X$, if $d \in W$ then $\iota(-1) \in W$ as well, so $\gamma^{-1}(W) = \alpha^{-1}(\iota^{-1}(W))$ is open in $I$; if $d \notin W$, then $\gamma^{-1}(W) = (0, 1] \cap \alpha^{-1}(\iota^{-1}(W))$, which is also open in $I$. Hence $\gamma$ is continuous.

*From $d$ to $\iota(z)$ with $z \ne -1$.* Because $S^1$ is [injectively path connected](../circle/injectively-path-connected.md), choose an injective continuous map $\alpha : I \to S^1$ with $\alpha(0) = -1$ and $\alpha(1) = z$. Define $\gamma : I \to X$ by $\gamma(0) = d$ and $\gamma(t) = \iota(\alpha(t))$ for $t \in (0, 1]$. Then $\gamma$ is injective, joins $d$ to $\iota(z)$, and is continuous by the same preimage check as in the previous case: $\gamma^{-1}(W)$ equals $\alpha^{-1}(\iota^{-1}(W))$ when $d \in W$ and $(0, 1] \cap \alpha^{-1}(\iota^{-1}(W))$ when $d \notin W$.

*From $\iota(z)$ to $d$.* Reversing the parameter via $t \mapsto \gamma(1 - t)$ on the injective path from $d$ to $\iota(z)$ constructed above gives an injective continuous map from $\iota(z)$ to $d$. $\blacksquare$
