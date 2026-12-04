---
value: true
status: lean
lean: TopologyByExample.KModifiedHewittBernsteinTPD.totallyPathDisconnectedSpace
---
With the coarser topology $\tau_0$, the space $(X, \tau_0)$ is totally path disconnected by the same proof as for [Hewitt's condensed Bernstein TPD corkscrew](../hewitt-bernstein-tpd/totally-path-disconnected.md), which holds for any attachment map $\Gamma$.

Because every $\tau_0$-open set is $\tau_K$-open, the identity map $(X, \tau_K) \to (X, \tau_0)$ is continuous and injective. Given any continuous path $\gamma : [0, 1] \to (X, \tau_K)$, its composition with the identity map is a continuous path in $(X, \tau_0)$, hence constant. Therefore $\gamma$ is constant, so $(X, \tau_K)$ is totally path disconnected. $\blacksquare$
