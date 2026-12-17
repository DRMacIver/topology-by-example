---
value: true
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnectedSpace_circle
---
## Proof

At any point $e^{i\theta} \in S^1$, the open arcs $U_\delta = \{e^{it} : |t - \theta| < \delta\}$ ($0 < \delta \le \pi$) form a neighbourhood base. Each map $t \mapsto e^{it}$ is a continuous bijection from $(\theta - \delta, \theta + \delta)$ onto $U_\delta$, and any two distinct points $e^{is}, e^{ir} \in U_\delta$ are joined inside $U_\delta$ by the injective path $u \mapsto e^{i((1 - u)s + ur)}$ ($u \in [0, 1]$). Hence every $U_\delta$ is open and injectively path connected. $\blacksquare$
