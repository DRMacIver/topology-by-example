---
value: true
status: lean
lean: TopologyByExample.QuadraticJuliaGraph.connectedSpace
lean_proof: 'TopologyByExample.QuadraticJuliaGraph.connectedSpace.toPreconnectedSpace'
---
## Proof

*Over $M$.* The projection to parameters is [open](results/projection.md).
It stays open over the [Mandelbrot set](../mandelbrot-set/index.md) $M$,
by taking both the inverse image of $M$ in the source and the relative
topology on $M$ in the target. Each fibre there is
[connected](../../families/quadratic-julia-sets/results/connectedness.md).
A separation would therefore project to a separation of
[$M$](../mandelbrot-set/connected.md).

*Over the exterior.* The [filled graph](../filled-quadratic-julia-graph/index.md)
has [closed projection](../filled-quadratic-julia-graph/results/parameter.md).
Its fibres agree with the Julia fibres outside $M$, where they are
[Cantor sets](../../families/quadratic-julia-sets/results/cantor.md),
and at $-2$, where both fibres equal the
[interval $[-2,2]$](../../families/filled-quadratic-julia-sets/results/interval.md).
This endpoint is approached from the [connected exterior](../mandelbrot-exterior/connected.md).
The [extension lemma](../../theorems/connected-graph-extension.md)
therefore gives connectedness of the full graph. $\blacksquare$
