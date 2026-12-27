---
name: 'Only the critical mark gives local connectedness'
status: lean
lean: TopologyByExample.locallyConnectedSpace_markedMandelbrotSet_iff
order: 7
---
## Statement

$M_z$ is locally connected if and only if $z=0$.

## Proof

At zero this is [local connectedness of the Mandelbrot set](../../../spaces/mandelbrot-set/locally-connected.md).
For a nonzero mark take a point in a [clopen Cantor patch](patches.md).
A connected neighbourhood inside the patch would have to be a singleton,
but the point is not isolated. $\blacksquare$
