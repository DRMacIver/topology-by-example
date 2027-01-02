---
property: uniquely-homogeneous
value: true
when: [rigid-scalars]
status: lean
lean: TopologyByExample.SharpGraphs.AdditiveGraph.uniquelyHomogeneous
lean_proof: 'TopologyByExample.SharpGraphs.AdditiveGraph.uniquelyHomogeneous D U h_rigid_scalars'
---
We apply the theorem on [homeomorphisms of transversal graphs](../../../theorems/transversal-graph-homeomorphisms.md) to the only coordinate. It is reflected in the sense of that
theorem if a translate is added, and otherwise $F$ has two elements. This is the condition needed there for the description of all homeomorphisms. We check the remaining hypotheses.

- The space $W$ is complete, as shown in the proof of that theorem. Hence $G_D$ is complete.
- Let $a\in G_D$, and let $\chi_ta$ be the family of the products with $\chi_t$. Since $\|\chi_tw-\chi_sw\|\le|t-s|$ for $w\in W$, the map $t\mapsto\chi_ta$ is a
  path from $0$ to $a$. So $G_D$ is path connected. The space $U$ is so by assumption.
- The functions $Q=0$ and $\beta=0$ satisfy all requirements.

So the homeomorphisms of $X$ are exactly the maps $T_x$ for $x\in X$, given in the vector space $V\times U$ by
$$
T_x(y)=\varepsilon(x)\,y+x ,
$$
where $\varepsilon(x)=1$ if the projection of $x$ to $V$ belongs to $B$, and $\varepsilon(x)=-1$ otherwise. Moreover $T_x(0)=x$.

Let $x,y\in X$. Then $T_yT_x^{-1}$ maps $x$ to $y$. If a homeomorphism $h$ maps $x$ to $y$, then $hT_x$ is the homeomorphism that maps $0$ to $y$. So $hT_x=T_y$ and
$h=T_yT_x^{-1}$. $\blacksquare$
