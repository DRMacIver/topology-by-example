---
property: trivial-first-homology
value: true
status: lean
lean: TopologyByExample.fillsJordanCurves_frontier_markedMandelbrotSet
when: [empty-interior]
lean_proof: '(TopologyByExample.fillsJordanCurves_frontier_markedMandelbrotSet h_empty_interior).trivialFirstHomology'
---
Under this hypothesis the boundary equals the whole closed set.
Apply its [homology calculation](../../marked-mandelbrot-sets/results/homology.md) with integer coefficients. $\blacksquare$
