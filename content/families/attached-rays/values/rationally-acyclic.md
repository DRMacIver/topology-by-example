---
property: rationally-acyclic
value: true
when: [rational]
status: lean
lean: TopologyByExample.AttachedRay.rational
lean_proof: "by have := h_rational; exact TopologyByExample.AttachedRay.rational (TopologyByExample.AttachedRay.vertex A)"
---
Each point off the ray can be joined to it inside its copy.
[Vanishing along the ray](../../../theorems/ray-homology-vanishing.md)
applied over $\mathbb Q$ gives zero homology in all positive degrees. $\blacksquare$
