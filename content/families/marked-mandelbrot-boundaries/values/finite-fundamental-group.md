---
property: finite-fundamental-group
value: true
status: lean
lean: TopologyByExample.fillsJordanCurves_frontier_markedMandelbrotSet
when: [empty-interior]
lean_proof: '(TopologyByExample.fillsJordanCurves_frontier_markedMandelbrotSet h_empty_interior).finiteFundamentalGroup'
---
Under this hypothesis the boundary equals the whole closed set.
Apply its [homotopy calculation](../../marked-mandelbrot-sets/results/homotopy.md). Every fundamental group is trivial. $\blacksquare$
