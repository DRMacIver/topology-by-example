---
name: 'Embedded arcs in small neighbourhoods'
kind: implication
hypotheses: [locally-path-connected, locally-hausdorff]
conclusion: locally-embedded-arc-connected
status: lean
lean: TopologyByExample.local_embedded
cross_ids:
  pi-base: [T000526]
---
## Statement

Every locally path connected, locally Hausdorff space is locally connected by embedded arcs.

## Proof

Intersect a given open neighbourhood with an open Hausdorff neighbourhood
of the point. Its path component at the point is open by local path
connectedness. This component is Hausdorff and path connected, so
[embedded arcs](path-connected-weak-hausdorff-implies-embedded-arc-connected.md)
join any two distinct points in it.
$\blacksquare$
