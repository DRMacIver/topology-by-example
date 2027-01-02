---
property: bihomogeneous
value: true
when: [characteristic-two, unreflected]
status: lean
lean: TopologyByExample.SharpGraphs.QuadraticGraph.bihomogeneous
lean_proof: 'TopologyByExample.SharpGraphs.QuadraticGraph.bihomogeneous D L J h_characteristic_two'
---
Let $x,y\in X$, and let $z\in X$ be the point with $\pi_*(z)=\pi_*(x)+\pi_*(y)$. The [homeomorphism](uniquely-homogeneous.md) $T_z$
satisfies
$$
\pi_*(T_z(x))=2\pi_*(x)+\pi_*(y)=\pi_*(y),\qquad \pi_*(T_z(y))=\pi_*(x)+2\pi_*(y)=\pi_*(x).
$$
Since $\pi_*$ determines the points of $X$, the map $T_z$ exchanges $x$ and $y$. $\blacksquare$
