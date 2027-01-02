---
property: abelian-homeomorphism-group
value: true
when: [unreflected]
status: lean
lean: TopologyByExample.SharpGraphs.QuadraticGraph.abelian
lean_proof: 'TopologyByExample.SharpGraphs.QuadraticGraph.abelian F D L J'
---
Now $\pi_*$ is the only coordinate besides $\upsilon$, and it determines the points of $X$. For the [homeomorphisms](uniquely-homogeneous.md) $T_x$ and $T_y$ we have
$$
\pi_*(T_xT_y(z))=\pi_*(z)+\pi_*(y)+\pi_*(x)=\pi_*(T_yT_x(z))\qquad(z\in X).
$$
So $T_xT_y=T_yT_x$. $\blacksquare$
