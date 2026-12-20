---
property: baire
value: false
when: [nonbaire]
status: lean
lean: TopologyByExample.FibreChain.baireSpace_iff
lean_proof: "fun h => h_nonbaire (TopologyByExample.FibreChain.baireSpace_iff.mp h)"
---
Take countably many dense opens in $X$ whose intersection misses
a nonempty open set. Their inverse images are dense open by continuity
and openness of the projection, and their intersection misses the inverse
image of the same open set. $\blacksquare$
