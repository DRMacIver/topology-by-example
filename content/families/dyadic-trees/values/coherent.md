---
property: coherent
value: false
when: [cofinite]
status: lean
lean: TopologyByExample.DyadicTree.cofinite_not_coherent
lean_proof: 'by subst F; exact TopologyByExample.DyadicTree.cofinite_not_coherent'
---
Let $A=\{(i::\varepsilon,1):i\in\mathbb N\}$. The sequence of these
points converges to both $(\varepsilon,0)$ and $(\varepsilon,1)$,
since they share these children. Adjoining either limit to $A$ gives
a compact set. Both sets are saturated because the space is $T_1$.

Their intersection $A$ is infinite and discrete. Indeed, the points
whose words equal $i::\varepsilon$ or have length at least two form
an open set, since it contains every child of each of its points.
It meets $A$ only at $(i::\varepsilon,1)$. Thus the intersection is
not compact. $\blacksquare$
