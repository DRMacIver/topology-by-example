---
value: false
status: lean
lean: TopologyByExample.overMandelbrotBoundary.not_fixedPointProperty
lean_proof: 'TopologyByExample.overMandelbrotBoundary.not_fixedPointProperty Set.Subset.rfl'
---
Let $i$ and $r$ be the [section and projection](results/retract.md).
For a [fixed-point-free self-map $f$ of $B$](../mandelbrot-boundary/fixed-point-property.md),
$i\circ f\circ r$ has no fixed point since applying $r$ would give
a fixed point of $f$. $\blacksquare$
