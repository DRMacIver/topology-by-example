---
name: 'A connected boundary detects the critical point'
status: lean
lean: TopologyByExample.isConnected_frontier_markedMandelbrotSet_iff
order: 2
---
## Statement

$\partial M_z$ is connected exactly when $z=0$.

## Proof

By the [component correspondence](components.md) the boundary has
one component exactly when $M_z$ does. Use the
[connectedness criterion](../../marked-mandelbrot-sets/results/connectedness.md). $\blacksquare$
