---
name: 'A path component with nowhere dense complement'
status: lean
lean: TopologyByExample.nowhereDense_compl_pathComponent_quadraticFilledJuliaGraph
order: 8
---
## Statement

The complement in $\mathcal K$ of the path component of $(-2,0)$
is nowhere dense.

## Proof

The component contains the corresponding component in $\mathcal J$.
It thus includes [every exterior fibre](../../quadratic-julia-graph/results/one-interval.md)
since $K_c=J_c$ there. It [meets every fibre over $M$](../../quadratic-julia-graph/results/fibre-density.md).
Over the [interior of $M$](../../mandelbrot-interior/results/attraction.md)
the filled Julia sets are connected, compact and
[locally connected](../../../families/filled-quadratic-julia-sets/results/local-connectedness.md)
by [attraction](../../../families/quadratic-julia-sets/results/attracting-landing.md).
By the [Hahn–Mazurkiewicz theorem](../../../theorems/hahn-mazurkiewicz.md)
they are path connected and lie entirely in the component.
The remaining points lie in the [nowhere dense set of boundary fibres](../../quadratic-julia-graph/results/boundary-fibres.md). $\blacksquare$
