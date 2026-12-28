---
property: semilocally-contractible
value: false
when: [not-pointed]
status: lean
lean: TopologyByExample.HomogeneousSigma.semi_iff
lean_proof: 'fun h ↦ h_not_pointed (TopologyByExample.HomogeneousSigma.semi_iff.mp h)'
---
By the [contraction criterion](../results/contractions.md)
a semilocal contraction would yield a pointed contraction of $X$
to every point. $\blacksquare$
