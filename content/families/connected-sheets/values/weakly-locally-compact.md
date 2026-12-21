---
property: weakly-locally-compact
value: false
when: [nonlocal]
status: lean
lean: TopologyByExample.Sheets.weaklyLocallyCompact
lean_proof: "fun h => h_nonlocal (@TopologyByExample.Sheets.weaklyLocallyCompact A h)"
---
A compact neighbourhood of an original point would project to
a compact neighbourhood in $X$, by continuity and openness of
$p$. Choose an original point with no such neighbourhood. $\blacksquare$
