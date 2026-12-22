---
property: unique-sequential-limits
value: false
when: [cofinite]
status: lean
lean: TopologyByExample.DyadicTree.cofinite_not_us
lean_proof: 'by subst F; exact TopologyByExample.DyadicTree.cofinite_not_us'
---
The sequence $(i::\varepsilon,1)$ converges both to $(\varepsilon,0)$
and to $(\varepsilon,1)$. Each term is a child of both points, so
every open neighbourhood of either contains all but finitely many
terms. $\blacksquare$
