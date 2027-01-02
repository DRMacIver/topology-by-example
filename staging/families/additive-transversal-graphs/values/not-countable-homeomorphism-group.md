---
property: countable-homeomorphism-group
value: false
status: lean
lean: TopologyByExample.SharpGraphs.AdditiveGraph.not_countableHomeo
lean_proof: 'TopologyByExample.SharpGraphs.AdditiveGraph.not_countableHomeo F D U r'
---
For $b\in B$ the translation $y\mapsto y+(b,\lambda(b))$ of $V\times U$ maps $X$ onto itself, because $S+b=S$ and $\lambda$ is linear. This gives different homeomorphisms of $X$ for
different $b$. So it suffices that $B$ is uncountable.

Let $s\in[0,1]$. By the theorem on [nearby points](../../../theorems/transversal-graph-nearby-points.md), applied to the point
$(((0,0,\chi_s,0,0),0),0)$ of $V\times U$, there is an element of $B$ with third entry $\chi_s$. These elements are different for different $s$. $\blacksquare$
