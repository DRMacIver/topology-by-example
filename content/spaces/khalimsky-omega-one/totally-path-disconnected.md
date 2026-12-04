---
value: false
status: lean
lean: TopologyByExample.KhalimskyOmegaOne.not_totallyPathDisconnectedSpace
---
Because $0$ is even, every open set containing $0$ also contains $1$, so $0 \in \overline{\{1\}}$. Define $\gamma : I \to X$ by $\gamma(t) = 1$ for $t < 1$ and $\gamma(1) = 0$. For any open subset $U \subseteq X$, if $0 \in U$ then $1 \in U$ and $\gamma^{-1}(U) = I$; if $0 \notin U$ and $1 \in U$ then $\gamma^{-1}(U) = [0, 1)$; and if neither lies in $U$ then $\gamma^{-1}(U) = \emptyset$. Thus $\gamma$ is a continuous path joining the distinct points $1$ and $0$, so $X$ is not totally path disconnected. $\blacksquare$
