---
name: 'A path component with nowhere dense complement'
status: lean
lean: TopologyByExample.nowhereDense_compl_pathComponent_quadraticJuliaGraph
order: 14
---
## Statement

The complement in $\mathcal J$ of the path component of $(-2,0)$
is nowhere dense.

## Proof

The component contains [all exterior fibres](one-interval.md).
It [meets every fibre](fibre-density.md) over the interior of $M$.
There the Julia sets are compact, connected and
[locally connected](../../../families/quadratic-julia-sets/results/attracting-landing.md),
since the [interior consists of attracting parameters](../../mandelbrot-interior/index.md).
By the [Hahn–Mazurkiewicz theorem](../../../theorems/hahn-mazurkiewicz.md)
each such fibre is path connected and contained in the component.
Only points in the [nowhere dense set of boundary fibres](boundary-fibres.md)
can remain. $\blacksquare$
