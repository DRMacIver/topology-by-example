---
property: bihomogeneous
value: false
when: [two-nonzero, unreflected]
status: lean
lean: TopologyByExample.SharpGraphs.QuadraticGraph.not_bihomogeneous
lean_proof: 'TopologyByExample.SharpGraphs.QuadraticGraph.not_bihomogeneous D L J h_two_nonzero'
---
Let $p\in\mathbb N\times L$ and let $x\in X$ be the point with $\pi_*(x)=(0,(0,e_p\chi_1,0))$. The only
[homeomorphism](uniquely-homogeneous.md) that maps $0$ to $x$ is $T_x$. It does not map $x$ to $0$, because $\pi_*(T_x(x))=2\pi_*(x)\ne0$. $\blacksquare$
