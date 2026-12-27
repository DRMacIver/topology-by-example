---
name: 'Discontinuities of the Julia set are dense on the boundary'
status: lean
lean: TopologyByExample.closure_not_continuousAt_quadraticJuliaCompact
order: 45
---
## Statement

The closure in the plane of the discontinuity set of
$c\mapsto J_c$ in the Hausdorff metric is exactly $B$.

## Proof

All discontinuities lie in the closed set $B$, by the
[continuity criterion](../../../families/quadratic-julia-sets/results/continuity.md).
The [parabolic parameters](parabolic.md) are dense in $B$.
At each of them the [interior of $K_c$ contains $0$](../../../families/filled-quadratic-julia-sets/results/parabolic-basin.md),
so the same criterion gives discontinuity. $\blacksquare$
