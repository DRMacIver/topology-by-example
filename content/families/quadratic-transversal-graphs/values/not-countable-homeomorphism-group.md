---
property: countable-homeomorphism-group
value: false
status: lean
lean: TopologyByExample.SharpGraphs.QuadraticGraph.not_countableHomeo
lean_proof: 'TopologyByExample.SharpGraphs.QuadraticGraph.not_countableHomeo F D L J'
---
The [homeomorphisms](uniquely-homogeneous.md) $T_x$ for $x\in X$ are pairwise different, because $T_x(0)=x$. So it suffices that $X$ is uncountable.

For $s\in[0,1]$ let $e_s\in E$ be the point with $\pi_k(e_s)=((0,0,\chi_s,0,0),0)$ for all $k$ and $\upsilon(e_s)=0$. By the theorem on
[nearby points](../../../theorems/transversal-graph-nearby-points.md) there is an $x_s\in X$ for which $\pi_k(x_s)$ differs from $\pi_k(e_s)$ only
in the second entry. The third entry of $\pi_*(x_s)$ is $\chi_s$, so the points $x_s$ are pairwise different. $\blacksquare$
