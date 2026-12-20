---
property: contractible
value: true
when: [contractible]
status: lean
lean: TopologyByExample.FibreChain.equiv
lean_proof: "(TopologyByExample.FibreChain.equiv A.label).contractibleSpace_iff.mpr h_contractible"
---
Collapse every chain to its bottom point. This map is homotopic to
the identity by applying it at time zero and using the identity at every
positive time. Continuity at zero follows because any open set containing
a bottom point contains the whole chain. The bottom section is
contractible by hypothesis. $\blacksquare$
