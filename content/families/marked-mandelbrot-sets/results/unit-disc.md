---
name: 'Every mark in the closed unit disc gives interior'
status: lean
lean: TopologyByExample.nonempty_interior_markedMandelbrotSet_of_norm_le_one
order: 9
---
## Statement

If $|z|\le1$, then $M_z$ contains a nonempty open disc.

## Proof

The [filled Julia set at zero](../../filled-quadratic-julia-sets/results/zero.md)
is the closed unit disc and $0$ is in the [interior of $M$](../../../spaces/mandelbrot-set/results/quarter-disc.md).
Apply the [interior criterion](interior.md). $\blacksquare$
