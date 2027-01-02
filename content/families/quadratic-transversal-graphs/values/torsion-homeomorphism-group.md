---
property: torsion-homeomorphism-group
value: true
when: [positive-characteristic]
status: lean
lean: TopologyByExample.SharpGraphs.QuadraticGraph.torsion
lean_proof: 'TopologyByExample.SharpGraphs.QuadraticGraph.torsion D L J h_positive_characteristic'
---
Let $n\ge1$ with $n\cdot1=0$ in $F$, and consider a [homeomorphism](uniquely-homogeneous.md) $T_x$. The map $v\mapsto\varepsilon_k(x)v+\pi_k(x)$
is a translation or its own inverse, so applying it twice is the translation by $2\pi_k(x)$ or the identity. In both cases $T_x^2$ acts on the coordinate $\pi_k$ as the
translation by some vector $v_k$, and $T_x^{2n}$ acts as the translation by $nv_k=0$. The coordinates $\pi_k$
determine the points of $X$, so $T_x^{2n}$ is the identity. $\blacksquare$
