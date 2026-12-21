---
property: contractible
value: true
when: [contractible]
status: lean
lean: TopologyByExample.Sheets.equiv
lean_proof: "(TopologyByExample.Sheets.equiv A).contractibleSpace_iff.mpr h_contractible"
---
Projection to $X$ followed by inclusion is homotopic to the
identity. Keep every point fixed until time one and then send it
to its projection. This is continuous since each point specialises
to its projection. Now contract $X$. $\blacksquare$
