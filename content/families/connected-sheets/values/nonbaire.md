---
property: baire
value: false
when: [nonbaire]
status: lean
lean: TopologyByExample.Sheets.baire_iff
lean_proof: "fun h => h_nonbaire ((TopologyByExample.Sheets.baire_iff A).mp h)"
---
Take countably many dense open subsets of $X$ whose intersection
misses a nonempty open set. Their inverse images are dense and
open by openness and continuity of $p$. Their intersection misses
the inverse image of the same nonempty open set. $\blacksquare$
