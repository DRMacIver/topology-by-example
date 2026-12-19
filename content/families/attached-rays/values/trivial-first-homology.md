---
property: trivial-first-homology
value: true
when: [first]
status: lean
lean: TopologyByExample.AttachedRay.first
lean_proof: "by have := h_first; exact TopologyByExample.AttachedRay.first (TopologyByExample.AttachedRay.vertex A)"
---
Apply [vanishing along the ray](../../../theorems/ray-homology-vanishing.md)
in degree one with integral coefficients. $\blacksquare$
