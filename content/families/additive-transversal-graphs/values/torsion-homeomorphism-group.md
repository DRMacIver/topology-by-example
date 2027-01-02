---
property: torsion-homeomorphism-group
value: true
when: [rigid-scalars, positive-characteristic]
status: lean
lean: TopologyByExample.SharpGraphs.AdditiveGraph.torsion
lean_proof: 'TopologyByExample.SharpGraphs.AdditiveGraph.torsion D U h_rigid_scalars h_positive_characteristic'
---
Let $n\ge1$ with $n\cdot1=0$ in $F$. Every [homeomorphism](uniquely-homogeneous.md) of $X$ has the form $T_x(y)=\pm y+x$. With the negative sign $T_x^2$ is the identity. With the positive sign
$T_x^n$ is the translation by $nx=0$. So $T_x^{2n}$ is the identity in both cases. $\blacksquare$
