---
value: false
status: lean
lean: TopologyByExample.HewittStarIndiscreteTail.not_completelyRegularSpace
---
The singleton $\{\iota(1)\}$ is closed in $H$: $\iota^{-1}(\{\iota(1)\}) = \{1\}$ is closed in $I$, and for every $i \in J$ the preimage $c_i^{-1}(\{\iota(1)\}) \subseteq \{a^-, a^+\}$ is finite, hence closed in the T₁ space $T$. Since $p : X \to H$ is continuous, the preimage $K = p^{-1}(\{\iota(1)\}) = \{\iota(1)\}$ is closed in $X$ and does not contain $\iota(0)$.

If $X$ were completely regular, there would exist a continuous function $f : X \to \mathbb{R}$ with $f(\iota(0)) = 0$ and $f(\iota(1)) = 1$. This is impossible because $X$ is [strongly connected](strongly-connected.md), so every continuous real-valued function on $X$ is constant. Hence $X$ is not completely regular. $\blacksquare$
