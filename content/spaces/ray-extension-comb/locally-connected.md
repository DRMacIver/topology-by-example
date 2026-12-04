---
value: false
status: lean
lean: TopologyByExample.RayExtensionComb.not_locallyConnectedSpace
---
## Proof

Suppose for a contradiction that $Y$ is locally connected. Because $\iota_1(X)$ is an open subset of $Y$, every point $x \in X$ and every open neighbourhood $U \subseteq X$ of $x$ yield an open neighbourhood $\iota_1(U)$ of $\iota_1(x)$ in $Y$, hence a connected open neighbourhood $V \subseteq \iota_1(U)$ of $\iota_1(x)$ in $Y$. Since $\iota_1 : X \to Y$ is an open embedding, $\iota_1^{-1}(V)$ is a connected open neighbourhood of $x$ inside $U$. Therefore the comb space $X$ is locally connected, contradicting that it is [not locally connected](../comb-space/locally-connected.md). $\blacksquare$
