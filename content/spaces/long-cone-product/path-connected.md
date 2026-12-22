---
value: true
status: lean
lean: TopologyByExample.LongConeChain.pathConnectedSpace_prod
lean_proof: "TopologyByExample.pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace.mpr (Or.inr TopologyByExample.LongConeChain.pathConnectedSpace_prod)"
---
The long ray is [path connected](../long-ray/path-connected.md). So it suffices to show that $M$ is path connected. For $(x,t)\in L\times(0,1]$ the map $\gamma\colon[0,1]\to M$ with $\gamma(s)=(x,(1-s)t)$ for $s<1$ and $\gamma(1)=\infty$ is a path from $(x,t)$ to $\infty$. It is continuous at $1$, because $W(\alpha,\varepsilon)$ contains all points $(x,r)$ with $r<\varepsilon$. $\blacksquare$
