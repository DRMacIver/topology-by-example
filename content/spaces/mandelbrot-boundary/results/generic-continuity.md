---
name: 'Both Julia sets vary continuously at generic boundary points'
status: lean
lean: TopologyByExample.MandelbrotBoundary.residual_continuousAt_juliaSets
order: 46
---
## Statement

For a residual set of $c\in B$ the maps $b\mapsto J_b$ and
$b\mapsto K_b$ are continuous at $c$ in the Hausdorff metric,
with $b$ free to vary in the whole plane.

## Proof

For a residual set of boundary parameters
[$K_c$ has empty interior](empty-interior.md).
The [Julia set is continuous](../../../families/quadratic-julia-sets/results/continuity.md)
at each such parameter and
[the filled set inherits continuity](../../../families/filled-quadratic-julia-sets/results/continuity.md). $\blacksquare$
