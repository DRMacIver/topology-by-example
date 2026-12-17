---
value: false
status: lean
lean: TopologyByExample.ReverseNatExtensionCantor.not_injectivelyPathConnectedSpace
---
## Proof

Suppose for a contradiction that $Y$ is injectively path connected. Choose an injective continuous map $\gamma : I \to Y$ with $\gamma(0) = \iota_2(0)$ and $\gamma(1) = \iota_2(1)$.

Consider the open set $W = \gamma^{-1}(U_0) \subseteq I$, where $U_0 = \iota_1(X) \cup \{\iota_2(0)\}$. Because $\gamma(0) = \iota_2(0) \in U_0$ and $\gamma(1) = \iota_2(1) \notin U_0$, we have $0 \in W$ and $1 \notin W$. Since $W$ is open in $I$, there exists $\delta \in (0, 1)$ such that $[0, \delta) \subseteq W$.

For every $t \in (0, \delta)$, we have $\gamma(t) \in U_0$ and $\gamma(t) \ne \gamma(0) = \iota_2(0)$ by injectivity of $\gamma$, so $\gamma(t) \in \iota_1(X)$. Hence $\gamma$ maps the connected interval $(0, \delta)$ continuously and injectively into the open subspace $\iota_1(X)$, which is homeomorphic to the Cantor set $X$. Because $X$ is [totally disconnected](../../theorems/countable-power-totally-disconnected.md), every continuous image of $(0, \delta)$ in $X$ has at most one point, contradicting that $\gamma$ is injective on $(0, \delta)$. $\blacksquare$
