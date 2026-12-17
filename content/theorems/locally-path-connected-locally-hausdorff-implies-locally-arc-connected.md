---
name: 'Embedded arcs in small neighbourhoods'
kind: implication
hypotheses: [locally-path-connected, locally-hausdorff]
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.local_embedded
cross_ids:
  pi-base: [T000526]
---
## Statement

Every locally path connected, locally Hausdorff space is locally arc connected.

## Proof

Intersect a given open neighbourhood with an open Hausdorff neighbourhood
of the point. Its path component at the point is open by local path
connectedness. This component is Hausdorff and path connected, so
[embedded arcs](path-connected-weak-hausdorff-implies-arc-connected.md)
join any two distinct points in it.
$\blacksquare$
