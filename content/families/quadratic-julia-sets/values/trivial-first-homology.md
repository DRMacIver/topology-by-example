---
property: trivial-first-homology
value: true
status: lean
lean: TopologyByExample.fillsJordanCurves_juliaSet
when: [empty-interior]
lean_proof: '(TopologyByExample.fillsJordanCurves_juliaSet h_empty_interior).trivialFirstHomology'
---
Under this hypothesis the boundary equals the whole closed set.
Apply its [homology calculation](../../filled-quadratic-julia-sets/results/homology.md) with integer coefficients. $\blacksquare$
