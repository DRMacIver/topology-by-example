---
value: true
status: lean
lean: TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.injectivelyPathConnectedSpace
---
## Proof

The space $X$ is nontrivial, injectively path connected, locally path connected, not T₀, not completely normal, and not locally injectively path connected. Two distinct points in $\iota_1(X)$ are joined by the image under $\iota_1$ of an injective path in $X$. Given $x \in X$ and $\alpha \in \omega_1$, pick $x' \in X \setminus \{x\}$ and an injective path $q : [0, 1] \to X$ from $x$ to $x'$; then $g(t) = \iota_1(q(t))$ for $t < 1$ and $g(1) = \iota_2(\alpha)$ is an injective path from $\iota_1(x)$ to $\iota_2(\alpha)$ (any open set meeting $\iota_2(\omega_1)$ contains $\iota_1(X)$). Given distinct $\alpha_1, \alpha_2 \in \omega_1$, pick any injective path $q : [0, 1] \to X$ between two distinct points of $X$; then $h(0) = \iota_2(\alpha_1)$, $h(1) = \iota_2(\alpha_2)$, and $h(t) = \iota_1(q(t))$ for $0 < t < 1$ is an injective path from $\iota_2(\alpha_1)$ to $\iota_2(\alpha_2)$. Thus $Y$ is injectively path connected. $\blacksquare$
