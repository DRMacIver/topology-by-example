---
name: 'Local connectedness above interior parameters'
status: lean
lean: TopologyByExample.mem_openLocallyConnectedLocus_filledGraph_of_interior
order: 5
---
## Statement

Above each $c\in\operatorname{int}M$, every point of $\mathcal K$
belongs to an open locally connected subspace of $\mathcal K$.

## Proof

For these parameters the [Julia sets are locally connected](../../quadratic-julia-graph/results/locally-connected.md),
and so are the [filled Julia sets](../../../families/filled-quadratic-julia-sets/results/local-connectedness.md).
Apply the [open chart construction](../../../theorems/graph-charts.md)
to the [motion of the plane](../../../families/quadratic-julia-sets/results/ambient-motion.md).
The chart is a product of an open disc with $K_c$, both locally connected. $\blacksquare$
