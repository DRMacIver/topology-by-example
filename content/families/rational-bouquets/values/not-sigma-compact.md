---
property: sigma-compact
value: false
status: lean
when: [uncountable, cocountable]
lean: TopologyByExample.RationalBouquet.not_sigmaCompact
lean_proof: "by subst c; exact TopologyByExample.RationalBouquet.not_sigmaCompact"
---
A compact set contains only finitely many of the points $(i,0)$.
Otherwise pick countably many of them on distinct lines. The individual
lines chosen, together with their complement, form an open cover with
no finite subcover of the compact set. Thus countably many compact sets
cannot cover all the zeros. $\blacksquare$
