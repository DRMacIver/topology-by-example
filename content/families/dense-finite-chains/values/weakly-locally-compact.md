---
property: weakly-locally-compact
value: false
when: [nonlocal]
status: lean
lean: TopologyByExample.FibreChain.weaklyLocallyCompactSpace_iff
lean_proof: "fun h => h_nonlocal (TopologyByExample.FibreChain.weaklyLocallyCompactSpace_iff.mp h)"
---
Every compact neighbourhood projects to a compact neighbourhood,
since projection is open and continuous. This is impossible over the
point specified in the hypothesis. $\blacksquare$
