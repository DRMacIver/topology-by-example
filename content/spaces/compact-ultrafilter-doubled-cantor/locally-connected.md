---
value: false
status: lean
lean: TopologyByExample.CompactUltrafilterDoubledCantor.not_locallyConnectedSpace
---
## Proof

The set $C_{\mathrm{base}}$ is open in $X$ and homeomorphic to the Cantor space $C = \{0, 1\}^{\mathbb{N}}$. Let $c_0 \in C$ be the constant zero sequence. Every open neighbourhood $V \subseteq C_{\mathrm{base}}$ of $b(c_0)$ contains a point $b(c_1)$ with $c_1 \ne c_0$ because $C$ has no isolated points. Choosing $k \in \mathbb{N}$ with $c_1(k) \ne c_0(k)$, the sets $\{b(c) : c(k) = c_0(k)\}$ and $\{b(c) : c(k) \ne c_0(k)\}$ are disjoint open subsets of $X$ covering $V$ and separating $b(c_0)$ from $b(c_1)$. Thus no open neighbourhood of $b(c_0)$ inside $C_{\mathrm{base}}$ is connected, so $X$ is not locally connected. $\blacksquare$
