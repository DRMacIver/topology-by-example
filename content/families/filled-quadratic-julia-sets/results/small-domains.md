---
name: 'Closures of bounded Fatou components near each Julia point'
status: lean
lean: TopologyByExample.infinite_fatou_closures_near
order: 17
when: [locally-connected, many-components]
---
## Statement

If $J_c$ is locally connected and $\operatorname{int}K_c$ is disconnected,
every plane neighbourhood of a point of $J_c$ contains the closures
of infinitely many components of $\operatorname{int}K_c$.

## Proof

Take a disc of radius $2r$ about the point inside the neighbourhood.
The concentric disc of radius $r$ meets
[infinitely many components](many-nearby.md). Only
[finitely many](diameters.md) have diameter at least $r$. The closures
of all the remaining components meeting the smaller disc lie inside
the larger one. Each such closure is a
[closed Jordan disc](../../../theorems/full-interior-jordan-domains.md)
because $K_c$ is a [locally connected](local-connectedness.md) compact
set with [connected exterior](../../quadratic-julia-sets/results/connectedness.md). $\blacksquare$
