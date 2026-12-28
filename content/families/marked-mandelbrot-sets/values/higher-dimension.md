---
property: dim-at-most-one
value: false
status: lean
lean: TopologyByExample.dimAtMostOneSpace_markedMandelbrotSet_iff
when: [has-interior]
lean_proof: 'fun h => h_has_interior.ne_empty (TopologyByExample.dimAtMostOneSpace_markedMandelbrotSet_iff.mp h)'
---
An open disc in $M_z$ contains a closed disc of positive radius. This
closed subspace [rules out dimension at most one](../../filled-quadratic-julia-sets/results/dimension.md). $\blacksquare$
