---
name: 'A locally connected boundary detects the critical point'
status: lean
lean: TopologyByExample.locallyConnectedSpace_frontier_markedMandelbrotSet_iff
order: 3
---
## Statement

$\partial M_z$ is locally connected exactly when $z=0$.

## Proof

The [ordinary boundary is locally connected](../../../spaces/mandelbrot-boundary/locally-connected.md).
For every other mark there is a
[clopen Cantor neighbourhood](../../marked-mandelbrot-sets/results/patches.md)
on the boundary. This open subspace has no connected neighbourhood
at any of its points. $\blacksquare$
