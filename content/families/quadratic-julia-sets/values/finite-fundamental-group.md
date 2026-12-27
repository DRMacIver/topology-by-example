---
property: finite-fundamental-group
value: true
status: lean
lean: TopologyByExample.fillsJordanCurves_juliaSet
when: [empty-interior]
lean_proof: '(TopologyByExample.fillsJordanCurves_juliaSet h_empty_interior).finiteFundamentalGroup'
---
Under this hypothesis the boundary equals the whole closed set.
Apply its [homotopy calculation](../../filled-quadratic-julia-sets/results/homotopy.md). Every fundamental group is trivial. $\blacksquare$
