---
value: false
status: lean
lean: TopologyByExample.ReverseNatExtensionBernstein.not_injectivelyPathConnectedSpace
---
## Proof

Suppose for a contradiction that $Y$ is injectively path connected. Choose an injective continuous map $\gamma : I \to Y$ with $\gamma(0) = \iota_2(0)$ and $\gamma(1) = \iota_2(1)$.

Consider the open set $W = \gamma^{-1}(U_0) \subseteq I$, where $U_0 = \iota_1(X) \cup \{\iota_2(0)\}$. Because $\gamma(0) = \iota_2(0) \in U_0$ and $\gamma(1) = \iota_2(1) \notin U_0$, we have $0 \in W$ and $1 \notin W$. Since $W$ is open in $I$, there exists $\delta \in (0, 1)$ such that $[0, \delta) \subseteq W$.

For every $t \in (0, \delta)$, we have $\gamma(t) \in U_0$ and $\gamma(t) \ne \gamma(0) = \iota_2(0)$ by injectivity of $\gamma$, so $\gamma(t) \in \iota_1(X)$. Restricting $\gamma$ to the closed subinterval $[\delta/3, 2\delta/3] \subseteq (0, \delta)$ and composing with $\iota_1^{-1}$ gives a nonconstant continuous path in Bernstein's connected set $X$, contradicting that $X$ is [totally path disconnected](../bernstein-connected-set/totally-path-disconnected.md). $\blacksquare$
