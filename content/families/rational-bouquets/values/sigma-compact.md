---
property: sigma-compact
value: true
status: lean
when: [cofinite]
lean: TopologyByExample.RationalBouquet.sigmaCompactSpace
lean_proof: "by subst c; exact TopologyByExample.RationalBouquet.sigmaCompactSpace"
---
For each $q\in\mathbb Q$ take $\infty$ and the point $q$ on each line.
In an open cover of this set a member containing $\infty$ leaves only
finitely many points uncovered, so the set is compact. These sets cover
the space. $\blacksquare$
