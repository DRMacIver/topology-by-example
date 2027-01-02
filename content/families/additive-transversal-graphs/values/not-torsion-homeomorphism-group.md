---
property: torsion-homeomorphism-group
value: false
when: [characteristic-zero]
status: lean
lean: TopologyByExample.SharpGraphs.AdditiveGraph.not_torsion
lean_proof: 'TopologyByExample.SharpGraphs.AdditiveGraph.not_torsion F D U r'
---
By the theorem on [nearby points](../../../theorems/transversal-graph-nearby-points.md), applied to the point $(((0,0,\chi_1,0,0),0),0)$, there is a nonzero $b\in B$. The translation by
$(b,\lambda(b))$ maps $X$ onto itself since $S+b=S$. Its $n$-th power is the translation by $n(b,\lambda(b))$, which is not the identity for $n\ge1$ as $nb\ne0$. $\blacksquare$
