---
value: true
status: lean
lean: TopologyByExample.SplitOriginHewittBernsteinTPD.totallyPathDisconnectedSpace
---
Define the collapse map $\pi : Y \to H$ by $\pi(z) = z$ for $z \in H'$ and $\pi(p^+) = \pi(p^-) = p_0$. This map is continuous: for any open set $U \subseteq H$, the preimage $\pi^{-1}(U) \cap H' = U \cap H'$ is open in $H'$, and whenever $p_0 \in U$ there exists $\varepsilon \in (0, 1/2]$ with $Q^+(\varepsilon) \cup Q^-(\varepsilon) \subseteq U \cap H'$, so $\pi^{-1}(U)$ is open in $Y$.

Let $\gamma : [0, 1] \to Y$ be any continuous path. Then $\pi \circ \gamma : [0, 1] \to H$ is a continuous path in the [totally path disconnected](../hewitt-bernstein-tpd/totally-path-disconnected.md) space $H$, so $\pi \circ \gamma$ is constant with some value $w \in H$. If $w \ne p_0$, then $\pi^{-1}(\{w\}) = \{w\}$ is a singleton, so $\gamma$ is constant. If $w = p_0$, then $\gamma([0, 1]) \subseteq \pi^{-1}(\{p_0\}) = \{p^+, p^-\}$. Because $Y$ is [Hausdorff](t2.md), the subspace $\{p^+, p^-\}$ is discrete, and connectedness of $[0, 1]$ forces $\gamma$ to be constant. Hence $Y$ is totally path disconnected. $\blacksquare$
