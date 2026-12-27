---
property: dim-at-most-one
value: false
status: lean
lean: TopologyByExample.dimAtMostOneSpace_filledJuliaSet_iff
when: [has-interior]
lean_proof: 'fun h ↦ h_has_interior.ne_empty (TopologyByExample.dimAtMostOneSpace_filledJuliaSet_iff.mp h)'
---
The [dimension test](../results/dimension.md) excludes covering dimension at most one in the presence of interior. $\blacksquare$
