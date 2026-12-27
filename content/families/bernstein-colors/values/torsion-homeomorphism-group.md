---
property: torsion-homeomorphism-group
value: false
when: [additive]
status: lean
lean: TopologyByExample.BernsteinGroup.infinite_order
lean_proof: 'TopologyByExample.BernsteinGroup.infinite_order A.property h_additive'
---
By [nondegeneracy](nondegenerate.md), choose $v\ne0$ in the subgroup.
Translation by $v$ has inverse translation by $-v$ and both are
continuous. Its $n$th iterate sends $0$ to $nv\ne0$ for every $n>0$. $\blacksquare$
