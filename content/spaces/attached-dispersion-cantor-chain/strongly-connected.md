---
value: true
status: lean
lean: TopologyByExample.AttachedDispersionCantorChain.stronglyConnectedSpace
---
## Proof

Let $f : A \to \mathbb{R}$ be continuous. The composition $f \circ \iota : X \to \mathbb{R}$ is continuous on the [dispersion Cantor chain](../dispersion-cantor-chain/index.md), which is [strongly connected](../dispersion-cantor-chain/strongly-connected.md), so $f(\iota(x)) = f(p_0)$ for every $x \in X$. Since every open neighbourhood of $p_0$ in $A$ contains $p_1$ and $\mathbb{R}$ is Hausdorff, $f(p_1) = f(p_0)$. Therefore $f$ is constant on $A$, so $A$ is strongly connected. $\blacksquare$
