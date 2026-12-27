---
name: 'A real mark gives a Cantor boundary exactly from radius two'
status: lean
lean: TopologyByExample.homeomorph_cantor_frontier_markedMandelbrotSet_ofReal_iff
order: 5
---
## Statement

For real $x$, $\partial M_x$ is homeomorphic to Cantor space if and only if $|x|\ge2$.

## Proof

The [boundary criterion](cantor.md) and the
[whole-set criterion](../../marked-mandelbrot-sets/results/cantor.md)
are equivalent. Apply the [real threshold theorem](../../marked-mandelbrot-sets/results/real-marks.md). $\blacksquare$
