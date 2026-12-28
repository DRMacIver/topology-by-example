---
name: 'A Cantor boundary precisely for Cantor loci'
status: lean
lean: TopologyByExample.homeomorph_cantor_frontier_markedMandelbrotSet_iff
order: 4
---
## Statement

$\partial M_z$ is a Cantor space exactly when $M_z$ is totally disconnected.

## Proof

If the frontier is Cantor, each of its components is a singleton.
The [corresponding components](components.md) of $M_z$ have the same
diameter, zero. Conversely, a totally disconnected $M_z$ contains no
disc and hence equals its frontier. Use the
[Cantor criterion for the whole set](../../marked-mandelbrot-sets/results/cantor.md). $\blacksquare$
