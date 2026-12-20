---
property: baire
value: true
when: [baire]
status: lean
lean: TopologyByExample.FibreChain.baireSpace_iff
lean_proof: "TopologyByExample.FibreChain.baireSpace_iff.mpr h_baire"
---
Every dense open set projects to a dense open set in $X$. For a
countable family of such sets, the intersection of the projections is
dense by hypothesis. The top points above this intersection lie in all
the given sets and meet every nonempty open set. $\blacksquare$
