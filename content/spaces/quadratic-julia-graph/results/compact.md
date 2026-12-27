---
name: 'Which points have compact neighbourhoods'
status: lean
lean: TopologyByExample.exists_compact_mem_nhds_quadraticJuliaGraph_iff
order: 4
---
## Statement

A point $(c,z)\in\mathcal J$ has a compact neighbourhood in
$\mathcal J$ if and only if $c\notin\partial M$.

## Proof

The [compact neighbourhood criterion](../../../theorems/compact-neighbourhood-criterion.md)
excludes exactly the points in the closure of
$\overline{\mathcal J}\setminus\mathcal J$. This closure is the
[filled graph over the boundary](../../boundary-filled-quadratic-julia-graph/results/added.md). $\blacksquare$
