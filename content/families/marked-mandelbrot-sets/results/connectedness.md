---
name: 'Connectedness detects the critical mark'
status: lean
lean: TopologyByExample.isConnected_markedMandelbrotSet_iff
order: 6
---
## Statement

$M_z$ is connected if and only if $z=0$.

## Proof

The [Mandelbrot set](../../../spaces/mandelbrot-set/connected.md) is connected.
For $z\ne0$, an [exterior point](patches.md) belongs to a singleton
component of $M_z$, which [has more than one point](../values/subsingleton.md). $\blacksquare$
