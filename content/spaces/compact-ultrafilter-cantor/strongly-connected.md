---
value: false
status: lean
lean: TopologyByExample.CompactUltrafilterCantor.not_stronglyConnectedSpace
---
## Proof

Define $h : X \to \mathbb{R}$ by $h(\infty) = 1$, $h(n) = 1$ for $n \in \mathbb{N}$, and $h(\iota(x, y)) = g(y)$ for $(x, y) \in Y$. For any open $G \subseteq \mathbb{R}$, the preimage $h^{-1}(G)$ satisfies conditions 1, 2, and 4 because either $1 \in G$ (so $\mathbb{N} \subseteq h^{-1}(G)$) or $1 \notin G$ (so $h^{-1}(G)$ avoids $\infty$, $\mathbb{N}$, and all $\iota(x, c_{\top})$), and $\iota^{-1}(h^{-1}(G)) = C \times g^{-1}(G)$ is open in $(Y, \tau)$. Thus $h$ is continuous. Since $h(\iota(c_{\bot}, c_{\bot})) = g(c_{\bot}) = 0 \ne 1 = h(\infty)$, the function $h$ is nonconstant, so $X$ is not strongly connected. $\blacksquare$
