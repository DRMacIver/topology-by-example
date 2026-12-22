---
value: true
status: lean
lean: TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces.LongConeOnePoint.locallyPathConnectedSpace_prod
---
The long ray is locally path connected: [every closed interval $[p,q]$ with $p<q$ is homeomorphic to $[0,1]$](../long-ray/results/closed-intervals-arcs.md), so the open intervals and the sets $\{x:x<q\}$ are path connected, and they form a base. Products of two locally path connected spaces are locally path connected. So it suffices to consider $M$. The open subspace $L\times(0,1]$ is locally path connected. We show that each set $W(\alpha,\varepsilon)$ is path connected. Let $(x,t)$ be a point of it. If $t<\varepsilon$ or $x>\alpha$, then $(x,r)\in W(\alpha,\varepsilon)$ for all $0<r\le t$. So $s\mapsto(x,(1-s)t)$ for $s<1$, with the value $\infty$ at $s=1$, is a path in $W(\alpha,\varepsilon)$ from $(x,t)$ to $\infty$. $\blacksquare$
