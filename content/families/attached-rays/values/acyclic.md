---
property: acyclic
value: true
when: [acyclic]
status: lean
lean: TopologyByExample.AttachedRay.acyclic
lean_proof: "by have := h_acyclic; exact TopologyByExample.AttachedRay.acyclic (TopologyByExample.AttachedRay.vertex A)"
---
The copies are path connected and meet the ray. In every positive
degree apply [vanishing along the ray](../../../theorems/ray-homology-vanishing.md)
with integral coefficients. $\blacksquare$
