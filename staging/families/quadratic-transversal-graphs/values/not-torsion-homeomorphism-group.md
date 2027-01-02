---
property: torsion-homeomorphism-group
value: false
when: [characteristic-zero]
status: lean
lean: TopologyByExample.SharpGraphs.QuadraticGraph.not_torsion
lean_proof: 'TopologyByExample.SharpGraphs.QuadraticGraph.not_torsion F D L J'
---
Let $p\in\mathbb N\times L$ and let $x\in X$ be the point with $\pi_*(x)=(0,(0,e_p\chi_1,0))$ and all other coordinates $\pi_k$ equal to $0$. The [homeomorphism](uniquely-homogeneous.md) $T_x$ acts
on the coordinate $\pi_*$ as the translation by $\pi_*(x)$. So $\pi_*(T_x^n(0))=n\,\pi_*(x)\ne0$ for all $n\ge1$, and $T_x$ has infinite order. $\blacksquare$
